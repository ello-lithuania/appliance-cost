//! Command line version of the `appliance-cost` library.

use appliance_cost::{energy_kwh, payback_years, summary};

const NAME: &str = "appliance-cost";
const HELP: &str = r#"Work out what an electric appliance costs to run.

usage: appliance-cost use WATTS HOURS_A_DAY --price N [options]
       appliance-cost label KWH_A_YEAR --price N
       appliance-cost compare KWH_A KWH_B --price N [--extra N]

  --price N        price of 1 kWh, from your bill
  --currency TEXT  currency shown (default EUR)
  --days N         days of use a week (default 7)
  --duty N         percent of the time at full power (default 100)
  --quantity N     number of appliances (default 1)
  --extra N        how much more the economical one costs to buy

example: appliance-cost use 2000 1.5 --price 0.25
"#;

/// Command line split into plain values and `--name value` options.
struct Args {
    plain: Vec<String>,
    named: Vec<(String, String)>,
    flags: Vec<String>,
}

fn fail(message: &str) -> ! {
    eprintln!("{NAME}: error: {message}\nRun {NAME} --help for the options.");
    std::process::exit(2)
}

fn number(text: &str) -> f64 {
    match text.replace(',', ".").parse::<f64>() {
        Ok(v) if v.is_finite() => v,
        _ => fail(&format!("not a number: {text}")),
    }
}

impl Args {
    fn read(with_value: &[&str], switches: &[&str]) -> Self {
        let mut out = Args { plain: vec![], named: vec![], flags: vec![] };
        let mut items = std::env::args().skip(1);
        while let Some(item) = items.next() {
            let (key, inline) = match item.split_once('=') {
                Some((k, v)) if k.starts_with("--") => (k.to_string(), Some(v.to_string())),
                _ => (item.clone(), None),
            };
            match key.as_str() {
                "--help" | "-h" => {
                    print!("{HELP}");
                    std::process::exit(0)
                }
                "--version" => {
                    println!("{}", env!("CARGO_PKG_VERSION"));
                    std::process::exit(0)
                }
                k if with_value.contains(&k) => match inline.or_else(|| items.next()) {
                    Some(v) => out.named.push((key, v)),
                    None => fail(&format!("{k} needs a value")),
                },
                k if switches.contains(&k) && inline.is_none() => out.flags.push(key),
                k if k.starts_with("--") => fail(&format!("unknown option: {k}")),
                _ => out.plain.push(item),
            }
        }
        out
    }

    fn text(&self, name: &str) -> Option<&str> {
        self.named.iter().rev().find(|(k, _)| k == name).map(|(_, v)| v.as_str())
    }

    fn num(&self, name: &str, default: f64) -> f64 {
        self.text(name).map_or(default, number)
    }
}

fn main() {
    if let Err(e) = run() {
        fail(&e.to_string())
    }
}

fn run() -> Result<(), Box<dyn std::error::Error>> {
    let a = Args::read(
        &["--price", "--currency", "--days", "--duty", "--quantity", "--extra"],
        &[],
    );
    let Some((command, values)) = a.plain.split_first() else { fail("give a command: use, label or compare") };
    let values: Vec<f64> = values.iter().map(|s| number(s)).collect();
    let Some(price) = a.text("--price").map(number) else { fail("--price is needed: the price of 1 kWh") };
    let currency = a.text("--currency").unwrap_or("EUR");
    let rows = match (command.as_str(), values.as_slice()) {
        ("use", &[watts, hours]) => {
            let day = energy_kwh(watts, hours, a.num("--duty", 100.0), a.num("--quantity", 1.0))?;
            summary(day, price, a.num("--days", 7.0))?
        }
        ("label", &[kwh]) => summary(kwh / 365.0, price, 7.0)?,
        ("compare", &[one, two]) => {
            let extra = a.text("--extra").map(number);
            if one < 0.0 || two < 0.0 || price < 0.0 || extra.is_some_and(|e| e < 0.0) {
                fail("values cannot be negative");
            }
            let saved = (one - two).abs();
            println!("Saved a year: {saved:.1} kWh, {:.2} {currency}", saved * price);
            if let Some(extra) = extra {
                match payback_years(extra, saved * price)? {
                    Some(years) => println!("The higher price pays back in {years:.1} years."),
                    None => println!("The higher price does not pay back."),
                }
            }
            return Ok(());
        }
        ("use" | "label" | "compare", _) => fail(&format!("wrong values for {command}")),
        _ => fail(&format!("unknown command: {command}")),
    };
    println!("{:6}{:>10}{currency:>10}", "", "kWh");
    for (name, p) in [("day", rows.day), ("week", rows.week), ("month", rows.month), ("year", rows.year)] {
        println!("{name:6}{:>10.2}{:>10.2}", p.kwh, p.cost);
    }
    Ok(())
}

#![doc = include_str!("../README.md")]
#![forbid(unsafe_code)]
#![warn(missing_docs)]

/// Why an input was refused.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Error(String);

impl std::fmt::Display for Error {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(&self.0)
    }
}

impl std::error::Error for Error {}

fn ensure(ok: bool, message: &str) -> Result<(), Error> {
    if ok {
        Ok(())
    } else {
        Err(Error(message.to_string()))
    }
}

/// Energy and its cost for one period.
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Period {
    /// Kilowatt-hours.
    pub kwh: f64,
    /// Cost in the currency of the price.
    pub cost: f64,
}

/// Result of [`summary`].
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Summary {
    /// A day on which the appliance is used.
    pub day: Period,
    /// A week.
    pub week: Period,
    /// One twelfth of a year.
    pub month: Period,
    /// 365 days.
    pub year: Period,
}

/// Kilowatt-hours used in a day; `duty_percent` is the share of time the appliance really draws
/// power, `quantity` how many of them there are.
pub fn energy_kwh(watts: f64, hours: f64, duty_percent: f64, quantity: f64) -> Result<f64, Error> {
    ensure(
        [watts, hours, duty_percent, quantity].iter().all(|v| v.is_finite() && *v >= 0.0),
        "values must be zero or more",
    )?;
    ensure(hours <= 24.0, "a day has 24 hours")?;
    ensure(duty_percent <= 100.0, "duty must be from 0 to 100")?;
    Ok(watts * hours * duty_percent / 100.0 * quantity / 1000.0)
}

/// Energy and cost per day, week, month and year.
pub fn summary(kwh_per_day: f64, price_per_kwh: f64, days_per_week: f64) -> Result<Summary, Error> {
    ensure(kwh_per_day.is_finite() && kwh_per_day >= 0.0, "energy must be zero or more")?;
    ensure(price_per_kwh.is_finite() && price_per_kwh >= 0.0, "price must be zero or more")?;
    ensure((0.0..=7.0).contains(&days_per_week), "days per week must be from 0 to 7")?;
    let of = |kwh: f64| Period { kwh, cost: kwh * price_per_kwh };
    let year = kwh_per_day * days_per_week / 7.0 * 365.0;
    Ok(Summary {
        day: of(kwh_per_day),
        week: of(kwh_per_day * days_per_week),
        month: of(year / 12.0),
        year: of(year),
    })
}

/// Years until a dearer but thriftier appliance pays off; `None` when it saves nothing.
pub fn payback_years(extra_price: f64, yearly_saving: f64) -> Result<Option<f64>, Error> {
    ensure(
        extra_price.is_finite() && extra_price >= 0.0,
        "price difference must be zero or more",
    )?;
    ensure(yearly_saving.is_finite(), "saving must be a number")?;
    Ok((yearly_saving > 0.0).then_some(extra_price / yearly_saving))
}

#[cfg(test)]
mod tests {
    use super::*;

    fn near(a: f64, b: f64) -> bool {
        (a - b).abs() <= 1e-9 * b.abs().max(1.0)
    }

    #[test]
    fn energy() {
        assert!(near(energy_kwh(2000.0, 1.5, 100.0, 1.0).unwrap(), 3.0));
        assert!(near(energy_kwh(1000.0, 10.0, 40.0, 2.0).unwrap(), 8.0));
        assert!(energy_kwh(-1.0, 1.0, 100.0, 1.0).is_err());
        assert!(energy_kwh(1.0, 25.0, 100.0, 1.0).is_err());
        assert!(energy_kwh(1.0, 1.0, 101.0, 1.0).is_err());
        assert!(energy_kwh(f64::NAN, 1.0, 100.0, 1.0).is_err());
    }

    #[test]
    fn cost() {
        let s = summary(3.0, 0.25, 7.0).unwrap();
        assert!(near(s.year.kwh, 1095.0));
        assert!(near(s.year.cost, 273.75));
        assert!(near(s.month.kwh, 91.25));
        assert!(near(s.week.kwh, 21.0));
        assert!(near(summary(1.0, 1.0, 3.5).unwrap().year.kwh, 182.5));
        assert!(summary(1.0, -1.0, 7.0).is_err());
        assert!(summary(1.0, 1.0, 8.0).is_err());
    }

    #[test]
    fn payback() {
        assert!(near(payback_years(90.0, 30.0).unwrap().unwrap(), 3.0));
        assert_eq!(payback_years(90.0, 0.0), Ok(None));
        assert!(payback_years(-1.0, 1.0).is_err());
    }
}

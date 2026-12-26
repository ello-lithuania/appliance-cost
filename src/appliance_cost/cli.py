import argparse
import json
import sys

from . import __version__, energy_kwh, payback_years, summary


def number(text):
    try:
        value = float(text.replace(",", "."))
    except ValueError:
        raise argparse.ArgumentTypeError(f"not a number: {text}")
    if value != value or value in (float("inf"), float("-inf")):
        raise argparse.ArgumentTypeError(f"not a number: {text}")
    return value


def build_parser():
    p = argparse.ArgumentParser(
        prog="appliance-cost",
        description="Work out what an electric appliance costs to run.",
        epilog="examples: appliance-cost use 2000 1.5 --price 0.25 | "
        "appliance-cost label 180 --price 0.25 | "
        "appliance-cost compare 300 180 --price 0.25 --extra 90",
    )
    p.add_argument("--version", action="version", version=__version__)
    sub = p.add_subparsers(dest="command", required=True)

    use = sub.add_parser("use", help="from power in watts and hours a day")
    use.add_argument("watts", type=number)
    use.add_argument("hours", type=number, help="hours of use on a day")
    use.add_argument("--days", type=number, default=7.0, help="days of use a week (default 7)")
    use.add_argument("--duty", type=number, default=100.0,
                     help="percent of the time at full power, e.g. with a thermostat (default 100)")
    use.add_argument("--quantity", type=int, default=1, help="number of appliances")

    label = sub.add_parser("label", help="from the yearly kWh on the energy label")
    label.add_argument("kwh", type=number)

    comp = sub.add_parser("compare", help="two appliances by yearly kWh")
    comp.add_argument("kwh_a", type=number)
    comp.add_argument("kwh_b", type=number)
    comp.add_argument("--extra", type=number, help="how much more the economical one costs to buy")

    for s in (use, label, comp):
        s.add_argument("--price", type=number, required=True, help="price of 1 kWh, from your bill")
        s.add_argument("--currency", default="EUR")
        s.add_argument("--json", action="store_true")
    return p


def main(argv=None):
    parser = build_parser()
    a = parser.parse_args(argv)
    try:
        if a.command == "compare":
            if min(a.kwh_a, a.kwh_b, a.price) < 0 or (a.extra or 0) < 0:
                raise ValueError("values cannot be negative")
            saving = abs(a.kwh_a - a.kwh_b)
            out = {"kwh_saved": saving, "cost_saved": saving * a.price}
            if a.extra is not None:
                out["payback_years"] = payback_years(a.extra, out["cost_saved"])
            if a.json:
                print(json.dumps(out))
                return 0
            print(f"Saved a year: {saving:.1f} kWh, {out['cost_saved']:.2f} {a.currency}")
            if a.extra is not None:
                years = out["payback_years"]
                print("The higher price does not pay back." if years is None
                      else f"The higher price pays back in {years:.1f} years.")
            return 0
        if a.command == "use":
            rows = summary(energy_kwh(a.watts, a.hours, a.duty, a.quantity), a.price, a.days)
        else:
            if a.kwh < 0:
                raise ValueError("kWh cannot be negative")
            rows = summary(a.kwh / 365, a.price)
    except ValueError as e:
        parser.error(str(e))
    if a.json:
        print(json.dumps(rows))
        return 0
    print(f"{'':6}{'kWh':>10}{a.currency:>10}")
    for name, r in rows.items():
        print(f"{name:6}{r['kwh']:>10.2f}{r['cost']:>10.2f}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

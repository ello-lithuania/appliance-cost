"""Running cost of an electric appliance."""

__version__ = "1.0.0"

DAYS_PER_YEAR = 365


def energy_kwh(watts, hours, duty=100.0, quantity=1):
    """Energy used in one day, in kWh.

    duty is the share of the time (in percent) the appliance draws full power,
    for example a heater with a thermostat.
    """
    if watts < 0 or hours < 0 or quantity < 0:
        raise ValueError("power, hours and quantity cannot be negative")
    if hours > 24:
        raise ValueError("a day has 24 hours")
    if not 0 <= duty <= 100:
        raise ValueError("duty must be between 0 and 100")
    return watts * hours * duty / 100 * quantity / 1000


def summary(kwh_per_day, price, days_per_week=7.0):
    """Energy and cost per day of use, week, month (1/12 year) and year."""
    if price < 0:
        raise ValueError("price cannot be negative")
    if not 0 <= days_per_week <= 7:
        raise ValueError("days per week must be between 0 and 7")
    year = kwh_per_day * days_per_week / 7 * DAYS_PER_YEAR
    rows = {
        "day": kwh_per_day,
        "week": kwh_per_day * days_per_week,
        "month": year / 12,
        "year": year,
    }
    return {k: {"kwh": v, "cost": v * price} for k, v in rows.items()}


def payback_years(extra_price, yearly_saving):
    """Years until a dearer but more economical appliance pays for itself."""
    if yearly_saving <= 0:
        return None
    return extra_price / yearly_saving

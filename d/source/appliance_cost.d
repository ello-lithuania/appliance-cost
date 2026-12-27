/// Electricity use and running cost of home appliances.
module appliance_cost;

import std.exception : enforce;
import std.math : isFinite;
import std.typecons : Nullable;

/// Energy and its cost for one period.
struct Period
{
    double kwh;
    double cost;
}

/// Result of `summary`.
struct Summary
{
    /// A day on which the appliance is used.
    Period day;
    Period week;
    /// One twelfth of a year.
    Period month;
    /// 365 days.
    Period year;
}

/// Kilowatt-hours used in a day; `dutyPercent` is the share of time the appliance really draws power.
double energyKwh(double watts, double hours, double dutyPercent = 100, double quantity = 1) @safe
{
    foreach (v; [watts, hours, dutyPercent, quantity])
        enforce(isFinite(v) && v >= 0, "values must be zero or more");
    enforce(hours <= 24, "a day has 24 hours");
    enforce(dutyPercent <= 100, "duty must be from 0 to 100");
    return watts * hours * dutyPercent / 100 * quantity / 1000;
}

/// Energy and cost per day, week, month and year.
Summary summary(double kwhPerDay, double pricePerKwh, double daysPerWeek = 7) @safe
{
    enforce(isFinite(kwhPerDay) && kwhPerDay >= 0, "energy must be zero or more");
    enforce(isFinite(pricePerKwh) && pricePerKwh >= 0, "price must be zero or more");
    enforce(daysPerWeek >= 0 && daysPerWeek <= 7, "days per week must be from 0 to 7");
    immutable year = kwhPerDay * daysPerWeek / 7 * 365;
    Period of(double kwh) { return Period(kwh, kwh * pricePerKwh); }
    return Summary(of(kwhPerDay), of(kwhPerDay * daysPerWeek), of(year / 12), of(year));
}

/// Years until a dearer but thriftier appliance pays off; null when it saves nothing.
Nullable!double paybackYears(double extraPrice, double yearlySaving) @safe
{
    enforce(isFinite(extraPrice) && extraPrice >= 0, "price difference must be zero or more");
    enforce(isFinite(yearlySaving), "saving must be a number");
    Nullable!double years;
    if (yearlySaving > 0)
        years = extraPrice / yearlySaving;
    return years;
}

unittest
{
    import std.exception : assertThrown;
    import std.math : isClose;

    assert(isClose(energyKwh(2000, 1.5), 3.0));
    assert(isClose(energyKwh(1000, 10, 40, 2), 8.0));
    auto s = summary(3, 0.25, 7);
    assert(isClose(s.year.kwh, 1095));
    assert(isClose(s.year.cost, 273.75));
    assert(isClose(s.month.kwh, 91.25));
    assert(isClose(s.week.kwh, 21));
    assert(isClose(summary(1, 1, 3.5).year.kwh, 182.5));
    assertThrown(energyKwh(-1, 1));
    assertThrown(energyKwh(1, 25));
    assertThrown(energyKwh(1, 1, 101));
    assertThrown(energyKwh(double.nan, 1));
    assertThrown(summary(1, -1));
    assertThrown(summary(1, 1, 8));
    assert(isClose(paybackYears(90, 30).get, 3));
    assert(paybackYears(90, 0).isNull);
}

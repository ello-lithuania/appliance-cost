/* SPDX-License-Identifier: MIT */
#include "appliance_cost.h"

#include <math.h>

double ac_energy_kwh(double watts, double hours, double duty, int quantity)
{
    if (!isfinite(watts) || watts < 0 || !(hours >= 0 && hours <= 24) || !(duty >= 0 && duty <= 100) || quantity < 0) {
        return NAN;
    }
    return watts * hours * duty / 100 * quantity / 1000;
}

double ac_year_kwh(double kwh_per_day, double days_per_week)
{
    if (!isfinite(kwh_per_day) || kwh_per_day < 0 || !(days_per_week >= 0 && days_per_week <= 7)) {
        return NAN;
    }
    return kwh_per_day * days_per_week / 7 * 365;
}

double ac_month_kwh(double kwh_per_day, double days_per_week)
{
    return ac_year_kwh(kwh_per_day, days_per_week) / 12;
}

double ac_cost(double kwh, double price_per_kwh)
{
    if (!isfinite(kwh) || kwh < 0 || !isfinite(price_per_kwh) || price_per_kwh < 0) {
        return NAN;
    }
    return kwh * price_per_kwh;
}

double ac_payback_years(double extra_price, double yearly_saving)
{
    if (!isfinite(extra_price) || !isfinite(yearly_saving)) {
        return NAN;
    }
    return yearly_saving > 0 ? extra_price / yearly_saving : INFINITY;
}

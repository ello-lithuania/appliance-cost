/* Running cost of an electric appliance per day, month and year from its power and hours of use. Plain C99, no allocations. */
/* SPDX-License-Identifier: MIT */
#ifndef APPLIANCE_COST_H
#define APPLIANCE_COST_H

#ifdef __cplusplus
extern "C" {
#endif

/* All functions return NAN when the input is not valid. */

/* Energy used in one day, kWh. hours is 0 to 24. duty (0 to 100) is the share
 * of the time the appliance draws full power, for example a heater with a
 * thermostat. */
double ac_energy_kwh(double watts, double hours, double duty, int quantity);

/* Energy in a year of 365 days, kWh, when used days_per_week (0 to 7). */
double ac_year_kwh(double kwh_per_day, double days_per_week);

/* One twelfth of the year, kWh. */
double ac_month_kwh(double kwh_per_day, double days_per_week);

/* Price of an amount of energy. */
double ac_cost(double kwh, double price_per_kwh);

/* Years until a dearer but more economical appliance pays for itself.
 * INFINITY when it saves nothing. */
double ac_payback_years(double extra_price, double yearly_saving);

#ifdef __cplusplus
}
#endif

#endif

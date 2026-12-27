/* Expected values come from the Python version in this repository. */
#include "appliance_cost.h"

#include <math.h>
#include <stdio.h>

static int failed, passed;

static void check(int ok, int line)
{
    if (ok) {
        passed++;
    } else {
        failed++;
        printf("line %d failed\n", line);
    }
}

static void close_to(double got, double want, int line)
{
    check(fabs(got - want) <= 1e-9 * (1 + fabs(want)), line);
}

int main(void)
{

    close_to(ac_energy_kwh(2000, 5, 60, 1), 6.0, __LINE__);
    close_to(ac_energy_kwh(45, 8, 100, 3), 1.08, __LINE__);
    close_to(ac_year_kwh(6, 7), 2190.0, __LINE__);
    close_to(ac_year_kwh(0.36, 5), 93.85714285714285, __LINE__);
    close_to(ac_month_kwh(0.36, 5), 7.82142857142857, __LINE__);
    close_to(ac_cost(ac_year_kwh(6, 7), 0.25), 547.5, __LINE__);
    close_to(ac_payback_years(120, 35), 3.4285714285714284, __LINE__);
    check(isnan(ac_energy_kwh(-1, 1, 100, 1)), __LINE__);
    check(isnan(ac_energy_kwh(100, 25, 100, 1)), __LINE__);
    check(isnan(ac_energy_kwh(100, 1, 101, 1)), __LINE__);
    check(isnan(ac_energy_kwh(100, 1, 100, -1)), __LINE__);
    check(isnan(ac_energy_kwh(NAN, 1, 100, 1)), __LINE__);
    check(isnan(ac_year_kwh(1, 8)), __LINE__);
    check(isnan(ac_month_kwh(-1, 7)), __LINE__);
    check(isnan(ac_cost(1, -0.1)), __LINE__);
    check(isinf(ac_payback_years(120, 0)), __LINE__);
    check(isinf(ac_payback_years(120, -5)), __LINE__);

    printf("%d passed, %d failed\n", passed, failed);
    return failed != 0;
}

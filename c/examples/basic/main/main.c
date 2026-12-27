#include <stdio.h>

#include "appliance_cost.h"

void app_main(void)
{
    double day = ac_energy_kwh(2000, 5, 60, 1); /* 2 kW heater, 5 hours, on 60 % of the time */

    printf("Per day: %.2f kWh\n", day);
    printf("Per month at 0.25 per kWh: %.2f\n", ac_cost(ac_month_kwh(day, 7), 0.25));
}

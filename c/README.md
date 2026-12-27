# appliance-cost for C

Turn the power of an appliance and its hours of use into energy and money. Useful in smart plugs and energy meters.

One header and one source file, C99, no memory allocation and no dependencies besides `math.h`.

## Install

```sh
idf.py add-dependency "ello-lithuania/appliance-cost^1.0.0"
```

Outside ESP-IDF, add `appliance_cost.c` and `include/appliance_cost.h` to your project, or use the CMake file.

## Example

```c
#include <stdio.h>
#include "appliance_cost.h"

double day = ac_energy_kwh(2000, 5, 60, 1); /* 2 kW heater, 5 hours, on 60 % of the time */

printf("Per day: %.2f kWh\n", day);
printf("Per month at 0.25 per kWh: %.2f\n", ac_cost(ac_month_kwh(day, 7), 0.25));
```

A complete ESP-IDF project is in `examples/basic`. All functions are described in [the header](include/appliance_cost.h).

## Licence

Made by [buiciai.lt](https://buiciai.lt/), a Lithuanian shop for the home, including [fans](https://buiciai.lt/produkto-kategorija/ventiliatoriai/) (in Lithuanian). MIT licence.

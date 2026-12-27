# appliance-cost for GNU Octave

Calculate how much electricity a home appliance uses, what it costs in a day, week, month and year, and when a more efficient model pays for itself.

```octave
pkg install https://github.com/ello-lithuania/appliance-cost/raw/main/octave/dist/appliance-cost-1.0.0.tar.gz
pkg load appliance-cost

kwh = energy_kwh (1500, 2)       # 3 kWh a day
c = running_cost (kwh, 0.25);
c.year                           # kWh and cost in a year
payback_years (120, 40)          # 3 years
```

`help energy_kwh` and the other function names explain the arguments. Vectors work wherever they make sense.

Works with Octave 7.1 and newer. Tests: `cd octave; run_tests` (installs the packaged file first).

Made for [buiciai.lt](https://buiciai.lt/), a Lithuanian home goods shop.

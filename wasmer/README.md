# appliance-cost

A small offline command line tool that works out what an electric appliance costs to run.

```
$ appliance-cost use 2000 1.5 --price 0.25
             kWh       EUR
day         3.00      0.75
week       21.00      5.25
month      91.25     22.81
year     1095.00    273.75
```

- `use WATTS HOURS`: from the power on the rating plate and the hours of use a day. `--days` sets days a week, `--duty` the share of time at full power (thermostats), `--quantity` the number of appliances.
- `label KWH`: from the yearly consumption on the energy label.
- `compare KWH KWH`: the yearly difference between two appliances; `--extra` tells when a dearer one pays back.
- `--price` is the price of 1 kWh from your own bill. The tool has no built-in prices and never goes online.
- `--json` for scripts, `--currency` for the column name.

A month is one twelfth of a 365-day year.

## Run

```
wasmer run ello-lithuania/appliance-cost -- use 2000 1.5 --price 0.25
```

The tool is a few plain Python files that run on the `python/python` package. It needs no network and reads no files.

Source: https://github.com/ello-lithuania/appliance-cost

Made for [buiciai.lt](https://buiciai.lt/), a Lithuanian shop for the home.

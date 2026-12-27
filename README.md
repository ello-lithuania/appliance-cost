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

## Install

From source: `pip install .` (Python 3.9 or newer, no dependencies). A snap recipe is in `snap/`.

## R package

```r
install.packages("appliancecost", repos = c("https://ello-lithuania.r-universe.dev", "https://cloud.r-project.org"))
library(appliancecost)
kwh <- energy_kwh(1500, hours = 2)     # 3 kWh a day
running_cost(kwh, price = 0.25)        # day, week, month, year
payback_years(120, yearly_saving = 40) # 3 years
```

## D library

The same calculations for D programs: `dub add appliance-cost`.

```d
import appliance_cost;
import std.stdio;

void main()
{
    auto s = summary(energyKwh(2000, 1.5), 0.25); // watts, hours a day, price per kWh
    writefln("%.0f kWh and %.2f a year", s.year.kwh, s.year.cost);
}
```

## Rust library

The same calculations for Rust programs are in [`rust/`](rust/).

## Java library

The same calculations for Java programs are in [`java/`](java/).

## Windows program

`choco install appliance-cost` once the package is approved, or the zip from the [releases](https://github.com/ello-lithuania/appliance-cost/releases). The source is in [`chocolatey/`](chocolatey/).

Made by [buiciai.lt](https://buiciai.lt/), a Lithuanian shop for the home. MIT licence.

# Working out the cost

All prices below are examples. Replace `0.25` with the price of 1 kWh from your bill.

## From the rating plate

`kWh a day = watts x hours x duty x quantity / 1000`

The power in watts is on a plate or sticker on the appliance. A heater of 2000 W used for an hour and a half every day is the example on the overview page. If it is used only five days a week:

```
$ appliance-cost use 2000 1.5 --days 5 --price 0.25
             kWh       EUR
day         3.00      0.75
week       15.00      3.75
month      65.18     16.29
year      782.14    195.54
```

A year has 365 days and a month is one twelfth of a year, so the month is an average and not a particular calendar month. The row for a day is a day on which the appliance is used.

## Appliances with a thermostat

Heaters, ovens and irons switch themselves on and off. `--duty` is the share of the time they draw full power. If a 2000 W heater runs for 8 hours but heats only 40 percent of that time:

```
$ appliance-cost use 2000 8 --duty 40 --price 0.25
             kWh       EUR
day         6.40      1.60
week       44.80     11.20
month     194.67     48.67
year     2336.00    584.00
```

The share depends on the room and the weather. A plug-in energy meter gives a better answer than a guess.

## From the energy label

Labels of fridges and freezers show the consumption in kWh a year. That already includes switching on and off:

```
$ appliance-cost label 180 --price 0.25
             kWh       EUR
day         0.49      0.12
week        3.45      0.86
month      15.00      3.75
year      180.00     45.00
```

Labels of some other appliances, such as washing machines and dishwashers, show kWh for 100 cycles. Multiply by your cycles a year and divide by 100 first.

## Is the more economical one worth it?

`compare` takes two yearly consumptions. `--extra` is how much more the economical one costs in the shop:

```
$ appliance-cost compare 300 180 --price 0.25 --extra 90
Saved a year: 120.0 kWh, 30.00 EUR
The higher price pays back in 3.0 years.
```

`payback years = extra price / yearly saving`

The calculation assumes that the price of electricity stays the same.

## Common questions

**The plate shows a range, such as 1850-2200 W.** Use the higher number to stay on the safe side.

**What about standby?** Treat it as a separate appliance: a few watts for 24 hours.

```
$ appliance-cost use 3 24 --price 0.25
             kWh       EUR
day         0.07      0.02
week        0.50      0.13
month       2.19      0.55
year       26.28      6.57
```

**Can I change the currency?** `--currency` changes the name of the column. It does not convert anything.

# appliance-cost

`appliance-cost` works out what an electric appliance costs to run: from its power and hours of use, or from the yearly consumption on its energy label. It is a small offline command line tool and Python library with no dependencies.

```
$ appliance-cost use 2000 1.5 --price 0.25
             kWh       EUR
day         3.00      0.75
week       21.00      5.25
month      91.25     22.81
year     1095.00    273.75
```

The price of electricity here is only an example. The tool has no built-in prices, so take the price of 1 kWh from your own bill.

## Install

You need Python 3.9 or newer.

```
git clone https://github.com/ello-lithuania/appliance-cost
cd appliance-cost
pip install .
```

## Where to go next

- [Working out the cost](guide.md) explains the formulas and shows worked examples.
- [Python library](library.md) lists the functions.

The project is free software under the MIT licence. It is maintained by [buiciai.lt](https://buiciai.lt/), a Lithuanian shop for the home. Report mistakes in the [issue tracker](https://github.com/ello-lithuania/appliance-cost/issues).

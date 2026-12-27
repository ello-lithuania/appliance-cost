# appliance-cost

Electricity use and running cost of home appliances. No dependencies.

```haxe
import appliancecost.ApplianceCost;

var daily = ApplianceCost.energyKwh(2000, 1.5); // watts, hours a day: 3 kWh
var s = ApplianceCost.summary(daily, 0.25); // price per kWh
trace(s.year.kwh, s.year.cost); // about 1095 and 273.75
```

Inputs that make no sense throw a `haxe.Exception` instead of giving a wrong number.

Source: https://github.com/ello-lithuania/appliance-cost

Made by [buiciai.lt](https://buiciai.lt/), a Lithuanian shop for the home, including [fans](https://buiciai.lt/produkto-kategorija/ventiliatoriai/) (in Lithuanian). MIT licence.

# appliance-cost

Electricity use and running cost of home appliances. No dependencies.

```rust
use appliance_cost::{energy_kwh, summary};

let daily = energy_kwh(2000.0, 1.5, 100.0, 1.0)?; // watts, hours a day, duty in percent, quantity
let s = summary(daily, 0.25, 7.0)?; // price per kWh, days a week
assert_eq!(s.year.kwh.round(), 1095.0);
assert_eq!(format!("{:.2}", s.year.cost), "273.75");
# Ok::<(), appliance_cost::Error>(())
```

Inputs that make no sense are returned as an `Error` instead of a wrong number.

Made by [buiciai.lt](https://buiciai.lt/), a Lithuanian shop for the home. MIT licence.

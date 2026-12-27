# appliance-cost

Energy use and running cost of an electric appliance. Plain Ruby 2.7 or newer, no dependencies.

```ruby
require "appliance_cost"

daily = ApplianceCost.energy_kwh(2000, 3, duty: 50) # => 3.0 kWh
ApplianceCost.summary(daily, 0.25)[:year].cost      # => 273.75
ApplianceCost.payback_years(100, 40)                # => 2.5
```

Add it to a `Gemfile` straight from GitHub:

```ruby
gem "appliance-cost", github: "ello-lithuania/appliance-cost", glob: "ruby/*.gemspec"
```

Inputs that make no sense raise an `ArgumentError` instead of giving a wrong number.

Made by [buiciai.lt](https://buiciai.lt/), a Lithuanian shop for the home, including [fans](https://buiciai.lt/produkto-kategorija/ventiliatoriai/) (in Lithuanian). MIT licence.

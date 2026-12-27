# Python library

```python
from appliance_cost import energy_kwh, summary, payback_years

s = summary(energy_kwh(2000, 1.5), 0.25)
print(s["year"])                # {'kwh': 1095.0, 'cost': 273.75}
print(payback_years(90, 30))    # 3.0
```

## `energy_kwh(watts, hours, duty=100.0, quantity=1)`

Energy used in one day, in kWh. `duty` is the share of the time at full power, in percent.

## `summary(kwh_per_day, price, days_per_week=7.0)`

Returns a dictionary with the keys `day`, `week`, `month` and `year`. Each holds `kwh` and `cost`.

## `payback_years(extra_price, yearly_saving)`

Years until a dearer but more economical appliance pays for itself, or `None` if it saves nothing.

Negative values and days longer than 24 hours raise `ValueError`.

# appliancecost

Running Cost of Home Appliances in R.

```r
install.packages("appliancecost", repos = c("https://ello-lithuania.r-universe.dev", "https://cloud.r-project.org"))
library(appliancecost)

kwh <- energy_kwh(1500, hours = 2)     # 3 kWh a day
running_cost(kwh, price = 0.25)        # day, week, month, year
payback_years(120, yearly_saving = 40) # 3 years
```

Made for [Buiciai.lt](https://buiciai.lt/). Source and issues: https://github.com/ello-lithuania/appliance-cost

# appliance-cost

Electricity use and running cost of home appliances. Pure Clojure, no dependencies.

```clojure
;; deps.edn
net.clojars.ellolt/appliance-cost {:mvn/version "1.0.0"}
```

```clojure
(require '[appliance-cost.core :as cost])

(def daily (cost/energy-kwh 2000 1.5)) ; watts, hours a day: 3.0 kWh
(get-in (cost/summary daily 0.25) [:year :cost]) ; 273.75 at 0.25 per kWh

;; a heater with a thermostat that draws full power 40 % of the time, two of them
(cost/energy-kwh 1000 10 {:duty 40 :quantity 2}) ; 8.0

(cost/payback-years 90 30) ; 3.0
```

Inputs that make no sense throw an `ex-info` instead of giving a wrong number.

Source: https://github.com/ello-lithuania/appliance-cost

Made by [buiciai.lt](https://buiciai.lt/), a Lithuanian shop for the home, including [fans](https://buiciai.lt/produkto-kategorija/ventiliatoriai/) (in Lithuanian). MIT licence.

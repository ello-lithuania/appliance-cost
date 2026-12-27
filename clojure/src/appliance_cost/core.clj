(ns appliance-cost.core
  "Running cost of an electric appliance.")

(def days-per-year 365)

(defn energy-kwh
  "Energy used in one day, in kWh.

  Options: :duty is the share of the time (in percent, 100 by default) the
  appliance draws full power, for example a heater with a thermostat;
  :quantity is the number of appliances."
  ([watts hours] (energy-kwh watts hours {}))
  ([watts hours {:keys [duty quantity] :or {duty 100 quantity 1}}]
   (when-not (and (<= 0 watts) (< watts ##Inf) (<= 0 quantity) (< quantity ##Inf))
     (throw (ex-info "power and quantity cannot be negative" {:watts watts :quantity quantity})))
   (when-not (<= 0 hours 24)
     (throw (ex-info "hours must be between 0 and 24" {:hours hours})))
   (when-not (<= 0 duty 100)
     (throw (ex-info "duty must be between 0 and 100" {:duty duty})))
   (/ (* (double watts) hours duty quantity) 100000)))

(defn summary
  "Energy and cost per :day of use, :week, :month (1/12 year) and :year."
  ([kwh-per-day price] (summary kwh-per-day price 7))
  ([kwh-per-day price days-per-week]
   (when-not (<= 0 price)
     (throw (ex-info "price cannot be negative" {:price price})))
   (when-not (<= 0 days-per-week 7)
     (throw (ex-info "days per week must be between 0 and 7" {:days-per-week days-per-week})))
   (let [week (* (double kwh-per-day) days-per-week)
         year (* (/ week 7) days-per-year)]
     (into {}
           (map (fn [[k kwh]] [k {:kwh kwh :cost (* kwh price)}]))
           {:day kwh-per-day :week week :month (/ year 12) :year year}))))

(defn payback-years
  "Years until a dearer but more economical appliance pays for itself.
  nil when nothing is saved."
  [extra-price yearly-saving]
  (when (pos? yearly-saving)
    (/ (double extra-price) yearly-saving)))

check_num <- function(x, name, low = 0, high = Inf) {
  if (!is.numeric(x) || any(!is.finite(x)) || any(x < low) || any(x > high))
    stop(name, " is out of range", call. = FALSE)
  invisible(TRUE)
}

energy_kwh <- function(watts, hours, duty = 100, quantity = 1) {
  check_num(watts, "watts")
  check_num(hours, "hours", 0, 24)
  check_num(duty, "duty", 0, 100)
  check_num(quantity, "quantity")
  watts * hours * duty / 100 * quantity / 1000
}

running_cost <- function(kwh_per_day, price, days_per_week = 7) {
  check_num(kwh_per_day, "kwh_per_day")
  check_num(price, "price")
  check_num(days_per_week, "days_per_week", 0, 7)
  if (length(kwh_per_day) != 1L || length(price) != 1L || length(days_per_week) != 1L)
    stop("give one number for each argument", call. = FALSE)
  year <- kwh_per_day * days_per_week / 7 * 365
  kwh <- c(kwh_per_day, kwh_per_day * days_per_week, year / 12, year)
  data.frame(period = c("day", "week", "month", "year"), kwh = kwh, cost = kwh * price)
}

payback_years <- function(extra_price, yearly_saving) {
  check_num(extra_price, "extra_price")
  check_num(yearly_saving, "yearly_saving", -Inf)
  ifelse(yearly_saving > 0, extra_price / yearly_saving, NA_real_)
}

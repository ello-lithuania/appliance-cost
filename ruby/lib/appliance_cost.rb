# frozen_string_literal: true

# Running cost of an electric appliance.
#
#   daily = ApplianceCost.energy_kwh(2000, 3, duty: 50)     # => 3.0
#   ApplianceCost.summary(daily, 0.25)[:year].cost          # => 273.75
module ApplianceCost
  VERSION = "1.0.0"

  # Days used for the yearly figures.
  DAYS_PER_YEAR = 365

  # Energy in kWh and what it costs, in the currency of the given price.
  Usage = Struct.new(:kwh, :cost)

  module_function

  # Energy used in one day.
  # @param watts [Numeric] power of one appliance
  # @param hours [Numeric] hours of use per day
  # @param duty [Numeric] share of the time, in percent, at full power,
  #   for example for a heater with a thermostat
  # @param quantity [Numeric] number of appliances
  # @return [Float] kWh per day
  # @raise [ArgumentError] if a value is out of range
  def energy_kwh(watts, hours, duty: 100, quantity: 1)
    watts, hours, duty, quantity = numbers(watts, hours, duty, quantity)
    if [watts, hours, quantity].any?(&:negative?)
      raise ArgumentError, "power, hours and quantity cannot be negative"
    end
    raise ArgumentError, "a day has 24 hours" if hours > 24
    raise ArgumentError, "duty must be between 0 and 100" unless duty.between?(0, 100)

    watts * hours * duty / 100 * quantity / 1000
  end

  # Energy and cost per day of use, week, month (1/12 of a year) and year.
  # @param kwh_per_day [Numeric] see {energy_kwh}
  # @param price [Numeric] price of one kWh
  # @param days_per_week [Numeric] days of use in a week
  # @return [Hash{Symbol => Usage}] keys :day, :week, :month and :year
  # @raise [ArgumentError] if a value is out of range
  def summary(kwh_per_day, price, days_per_week: 7)
    kwh_per_day, price, days_per_week = numbers(kwh_per_day, price, days_per_week)
    raise ArgumentError, "energy and price cannot be negative" if kwh_per_day.negative? || price.negative?
    raise ArgumentError, "days per week must be between 0 and 7" unless days_per_week.between?(0, 7)

    year = kwh_per_day * days_per_week / 7 * DAYS_PER_YEAR
    { day: kwh_per_day, week: kwh_per_day * days_per_week, month: year / 12, year: year }
      .transform_values { |kwh| Usage.new(kwh, kwh * price) }
  end

  # Years until a dearer but more economical appliance pays for itself.
  # @param extra_price [Numeric] how much more it costs to buy
  # @param yearly_saving [Numeric] how much less it costs to run in a year
  # @return [Float, nil] nil when nothing is saved
  def payback_years(extra_price, yearly_saving)
    extra_price, yearly_saving = numbers(extra_price, yearly_saving)
    yearly_saving.positive? ? extra_price / yearly_saving : nil
  end

  # @private
  def numbers(*values)
    values.map do |value|
      number = Float(value)
      raise ArgumentError, "values must be finite" unless number.finite?

      number
    end
  end
  private_class_method :numbers
end

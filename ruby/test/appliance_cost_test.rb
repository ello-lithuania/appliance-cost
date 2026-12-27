# frozen_string_literal: true

require "minitest/autorun"
require "appliance_cost"

# Expected numbers come from the Python version in ../../src.
class ApplianceCostTest < Minitest::Test
  def test_energy
    assert_in_delta 3.0, ApplianceCost.energy_kwh(2000, 3, duty: 50), 1e-12
    assert_in_delta 4.5, ApplianceCost.energy_kwh(1500, 2.5, duty: 60, quantity: 2), 1e-12
  end

  def test_summary
    summary = ApplianceCost.summary(ApplianceCost.energy_kwh(1500, 2.5, duty: 60, quantity: 2), 0.23, days_per_week: 5)
    assert_equal %i[day week month year], summary.keys
    assert_in_delta 4.5, summary[:day].kwh, 1e-9
    assert_in_delta 1.0350000000000001, summary[:day].cost, 1e-9
    assert_in_delta 22.5, summary[:week].kwh, 1e-9
    assert_in_delta 5.175, summary[:week].cost, 1e-9
    assert_in_delta 97.76785714285715, summary[:month].kwh, 1e-9
    assert_in_delta 22.486607142857146, summary[:month].cost, 1e-9
    assert_in_delta 1173.2142857142858, summary[:year].kwh, 1e-9
    assert_in_delta 269.8392857142857, summary[:year].cost, 1e-9
    assert_in_delta 273.75, ApplianceCost.summary(3, 0.25)[:year].cost, 1e-9
  end

  def test_payback
    assert_in_delta 2.5, ApplianceCost.payback_years(100, 40), 1e-12
    assert_nil ApplianceCost.payback_years(100, 0)
    assert_nil ApplianceCost.payback_years(100, -5)
  end

  def test_refuses_impossible_values
    [[-1, 1, 100, 1], [1, 25, 100, 1], [1, 1, 101, 1], [1, 1, 100, -1], [Float::NAN, 1, 100, 1]].each do |w, h, d, q|
      assert_raises(ArgumentError) { ApplianceCost.energy_kwh(w, h, duty: d, quantity: q) }
    end
    assert_raises(ArgumentError) { ApplianceCost.summary(1, -0.1) }
    assert_raises(ArgumentError) { ApplianceCost.summary(1, 0.1, days_per_week: 8) }
  end
end

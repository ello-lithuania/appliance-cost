package lt.buiciai.appliancecost;

import java.util.OptionalDouble;

/** Running cost of appliances. Impossible values throw an {@link IllegalArgumentException}. */
public final class ApplianceCost {
    private ApplianceCost() {
    }

    /**
     * Kilowatt-hours used in a day by one appliance that draws its full power all the time.
     *
     * @param watts power in watts
     * @param hours hours of use a day, from 0 to 24
     * @return kilowatt-hours a day
     */
    public static double energyKwh(double watts, double hours) {
        return energyKwh(watts, hours, 100, 1);
    }

    /**
     * Kilowatt-hours used in a day.
     *
     * @param watts power in watts
     * @param hours hours of use a day, from 0 to 24
     * @param dutyPercent share of that time the appliance really draws power, from 0 to 100
     * @param quantity how many appliances there are
     * @return kilowatt-hours a day
     */
    public static double energyKwh(double watts, double hours, double dutyPercent, double quantity) {
        for (double v : new double[] {watts, hours, dutyPercent, quantity}) {
            ensure(v >= 0 && !Double.isInfinite(v), "values must be zero or more");
        }
        ensure(hours <= 24, "a day has 24 hours");
        ensure(dutyPercent <= 100, "duty must be from 0 to 100");
        return watts * hours * dutyPercent / 100 * quantity / 1000;
    }

    /**
     * Energy and cost of an appliance used every day.
     *
     * @param kwhPerDay kilowatt-hours a day
     * @param pricePerKwh price of a kilowatt-hour in any currency
     * @return the summary
     */
    public static Summary summary(double kwhPerDay, double pricePerKwh) {
        return summary(kwhPerDay, pricePerKwh, 7);
    }

    /**
     * Energy and cost per day of use, week, month and year.
     *
     * @param kwhPerDay kilowatt-hours a day of use
     * @param pricePerKwh price of a kilowatt-hour in any currency
     * @param daysPerWeek days of use a week, from 0 to 7
     * @return the summary
     */
    public static Summary summary(double kwhPerDay, double pricePerKwh, double daysPerWeek) {
        ensure(kwhPerDay >= 0 && !Double.isInfinite(kwhPerDay), "energy must be zero or more");
        ensure(pricePerKwh >= 0 && !Double.isInfinite(pricePerKwh), "price must be zero or more");
        ensure(daysPerWeek >= 0 && daysPerWeek <= 7, "days per week must be from 0 to 7");
        return new Summary(kwhPerDay, pricePerKwh, daysPerWeek);
    }

    /**
     * Years until a dearer but thriftier appliance pays off.
     *
     * @param extraPrice how much more it costs, zero or more
     * @param yearlySaving how much it saves in a year
     * @return years, or empty when it saves nothing
     */
    public static OptionalDouble paybackYears(double extraPrice, double yearlySaving) {
        ensure(extraPrice >= 0 && !Double.isInfinite(extraPrice), "price difference must be zero or more");
        ensure(!Double.isNaN(yearlySaving) && !Double.isInfinite(yearlySaving), "saving must be a number");
        return yearlySaving > 0 ? OptionalDouble.of(extraPrice / yearlySaving) : OptionalDouble.empty();
    }

    private static void ensure(boolean ok, String message) {
        if (!ok) {
            throw new IllegalArgumentException(message);
        }
    }

    /** Energy and its cost for one period; the cost is in the currency of the price. */
    public static final class Period {
        private final double kwh;
        private final double cost;

        private Period(double kwh, double price) {
            this.kwh = kwh;
            this.cost = kwh * price;
        }

        /**
         * Energy used in the period.
         *
         * @return kilowatt-hours
         */
        public double kwh() {
            return kwh;
        }

        /**
         * Cost of that energy.
         *
         * @return cost in the currency of the price
         */
        public double cost() {
            return cost;
        }
    }

    /** A day of use, a week, one twelfth of a year and 365 days. */
    public static final class Summary {
        private final Period day;
        private final Period week;
        private final Period month;
        private final Period year;

        private Summary(double kwhPerDay, double price, double daysPerWeek) {
            double yearly = kwhPerDay * daysPerWeek / 7 * 365;
            this.day = new Period(kwhPerDay, price);
            this.week = new Period(kwhPerDay * daysPerWeek, price);
            this.month = new Period(yearly / 12, price);
            this.year = new Period(yearly, price);
        }

        /**
         * One day of use.
         *
         * @return energy and cost
         */
        public Period day() {
            return day;
        }

        /**
         * One week.
         *
         * @return energy and cost
         */
        public Period week() {
            return week;
        }

        /**
         * One twelfth of a year.
         *
         * @return energy and cost
         */
        public Period month() {
            return month;
        }

        /**
         * A year of 365 days.
         *
         * @return energy and cost
         */
        public Period year() {
            return year;
        }
    }
}

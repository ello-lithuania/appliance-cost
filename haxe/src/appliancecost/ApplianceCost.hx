package appliancecost;

/** Energy and its cost for one period; the cost is in the currency of the price. **/
typedef Period = {
	final kwh:Float;
	final cost:Float;
}

/** A day of use, a week, one twelfth of a year and 365 days. **/
typedef Summary = {
	final day:Period;
	final week:Period;
	final month:Period;
	final year:Period;
}

/** Running cost of appliances. Impossible values throw a `haxe.Exception`. **/
class ApplianceCost {
	/**
		Kilowatt-hours used in a day. `dutyPercent` is the share of time the appliance really
		draws power, `quantity` how many of them there are.
	**/
	public static function energyKwh(watts:Float, hours:Float, dutyPercent:Float = 100, quantity:Float = 1):Float {
		for (v in [watts, hours, dutyPercent, quantity])
			ensure(Math.isFinite(v) && v >= 0, "values must be zero or more");
		ensure(hours <= 24, "a day has 24 hours");
		ensure(dutyPercent <= 100, "duty must be from 0 to 100");
		return watts * hours * dutyPercent / 100 * quantity / 1000;
	}

	/** Energy and cost per day, week, month and year. **/
	public static function summary(kwhPerDay:Float, pricePerKwh:Float, daysPerWeek:Float = 7):Summary {
		ensure(Math.isFinite(kwhPerDay) && kwhPerDay >= 0, "energy must be zero or more");
		ensure(Math.isFinite(pricePerKwh) && pricePerKwh >= 0, "price must be zero or more");
		ensure(daysPerWeek >= 0 && daysPerWeek <= 7, "days per week must be from 0 to 7");
		function of(kwh:Float):Period
			return {kwh: kwh, cost: kwh * pricePerKwh};
		var year = kwhPerDay * daysPerWeek / 7 * 365;
		return {
			day: of(kwhPerDay),
			week: of(kwhPerDay * daysPerWeek),
			month: of(year / 12),
			year: of(year)
		};
	}

	/** Years until a dearer but thriftier appliance pays off; `null` when it saves nothing. **/
	public static function paybackYears(extraPrice:Float, yearlySaving:Float):Null<Float> {
		ensure(Math.isFinite(extraPrice) && extraPrice >= 0, "price difference must be zero or more");
		ensure(Math.isFinite(yearlySaving), "saving must be a number");
		return yearlySaving > 0 ? extraPrice / yearlySaving : null;
	}

	static function ensure(ok:Bool, message:String):Void {
		if (!ok)
			throw new haxe.Exception(message);
	}
}

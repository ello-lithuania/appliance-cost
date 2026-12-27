import appliancecost.ApplianceCost;

class Test {
	static var failures = 0;

	static function ok(condition:Bool, what:String):Void {
		if (!condition) {
			failures++;
			Sys.println("FAIL " + what);
		}
	}

	static function near(a:Null<Float>, b:Float, what:String):Void {
		ok(a != null && Math.abs(a - b) <= 1e-8 * Math.max(Math.abs(b), 1), what + ": got " + a);
	}

	static function refused(f:() -> Void, what:String):Void {
		var thrown = false;
		try
			f()
		catch (e:haxe.Exception)
			thrown = true;
		ok(thrown, "accepted " + what);
	}

	static function main() {
		near(ApplianceCost.energyKwh(2000, 1.5), 3, "energy");
		near(ApplianceCost.energyKwh(1000, 10, 40, 2), 8, "duty and quantity");
		refused(() -> ApplianceCost.energyKwh(-1, 1), "negative watts");
		refused(() -> ApplianceCost.energyKwh(1, 25), "25 hours");
		refused(() -> ApplianceCost.energyKwh(1, 1, 101), "duty 101");
		refused(() -> ApplianceCost.energyKwh(Math.NaN, 1), "NaN watts");
		var s = ApplianceCost.summary(3, 0.25);
		near(s.day.cost, 0.75, "day cost");
		near(s.week.kwh, 21, "week");
		near(s.month.kwh, 91.25, "month");
		near(s.year.kwh, 1095, "year");
		near(s.year.cost, 273.75, "year cost");
		near(ApplianceCost.summary(1, 1, 3.5).year.kwh, 182.5, "half weeks");
		refused(() -> ApplianceCost.summary(1, -1), "negative price");
		refused(() -> ApplianceCost.summary(1, 1, 8), "8 days");
		refused(() -> ApplianceCost.summary(1, 1, Math.NaN), "NaN days");
		near(ApplianceCost.paybackYears(90, 30), 3, "payback");
		ok(ApplianceCost.paybackYears(90, 0) == null, "no payback");
		refused(() -> ApplianceCost.paybackYears(-1, 1), "negative price difference");
		Sys.println(failures == 0 ? "ok" : failures + " failed");
		Sys.exit(failures == 0 ? 0 : 1);
	}
}

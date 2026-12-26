import contextlib, io, json, unittest
from appliance_cost import energy_kwh, payback_years, summary
from appliance_cost.cli import main


def run(*args):
    out = io.StringIO()
    with contextlib.redirect_stdout(out):
        assert main(list(args)) == 0
    return out.getvalue()


class T(unittest.TestCase):
    def test_energy(self):
        self.assertAlmostEqual(energy_kwh(2000, 1.5), 3.0)
        self.assertAlmostEqual(energy_kwh(1000, 10, duty=40, quantity=2), 8.0)

    def test_summary(self):
        s = summary(3.0, 0.25, 7)
        self.assertAlmostEqual(s["year"]["kwh"], 1095)
        self.assertAlmostEqual(s["year"]["cost"], 273.75)
        self.assertAlmostEqual(s["month"]["kwh"], 91.25)
        self.assertAlmostEqual(summary(1, 1, 3.5)["year"]["kwh"], 182.5)

    def test_limits(self):
        for a in ((-1, 1), (1, 25), (1, 1, 101)):
            with self.assertRaises(ValueError):
                energy_kwh(*a)

    def test_payback(self):
        self.assertAlmostEqual(payback_years(90, 30), 3)
        self.assertIsNone(payback_years(90, 0))

    def test_cli(self):
        self.assertAlmostEqual(json.loads(run("label", "365", "--price", "0,2", "--json"))["day"]["kwh"], 1)
        self.assertIn("pays back in 3.0 years", run("compare", "300", "180", "--price", "0.25", "--extra", "90"))
        self.assertIn("273.75", run("use", "2000", "1.5", "--price", "0.25"))
        for bad in (["use", "nan", "1", "--price", "1"], ["use", "10", "30", "--price", "1"]):
            with self.assertRaises(SystemExit), contextlib.redirect_stderr(io.StringIO()):
                main(bad)


unittest.main()

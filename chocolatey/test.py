"""Compares the Windows program with the Python version of the same tool."""
import os
import subprocess
import sys

EXE = os.path.abspath(sys.argv[1])
SAME = ['use 2000 1.5 --price 0.25', 'label 180 --price 0.25', 'compare 300 180 --price 0.25 --extra 90', 'compare 100 100 --price 0,2 --extra 5', 'use 60 5 --days 3 --duty 40 --quantity 4 --price 0,19 --currency USD']
WRONG = ['use 2000 1.5', 'use 1 30 --price 1', 'boil 1 --price 1']


def run(command):
    r = subprocess.run(command, capture_output=True, text=True, encoding="utf-8")
    return r.returncode, r.stdout


for line in SAME:
    ours = run([EXE, *line.split()])
    python = run([sys.executable, "-m", "appliance_cost.cli", *line.split()])
    assert ours == python and ours[0] == 0, (line, ours, python)
for line in WRONG:
    ours = run([EXE, *line.split()])
    assert ours == (2, ""), (line, ours)
assert run([EXE, "--version"]) == (0, "1.0.0\n")
assert "usage:" in run([EXE, "--help"])[1]
print(len(SAME) + len(WRONG) + 2, "checks passed")

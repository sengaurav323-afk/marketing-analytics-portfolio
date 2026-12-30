"""Compare first-click, last-click and linear attribution on converting journeys."""
import csv
from collections import defaultdict
from pathlib import Path

totals = defaultdict(lambda: [0.0, 0.0, 0.0])
with open(Path(__file__).with_name("journeys.csv")) as f:
    for row in csv.DictReader(f):
        path, revenue = row["path"].split(">"), float(row["revenue"])
        totals[path[0]][0] += revenue
        totals[path[-1]][1] += revenue
        for channel in path:
            totals[channel][2] += revenue / len(path)

print("| Channel | First-click | Last-click | Linear |")
print("|---|---|---|---|")
for channel, v in sorted(totals.items()):
    print(f"| {channel} | {v[0]:.0f} | {v[1]:.0f} | {v[2]:.1f} |")

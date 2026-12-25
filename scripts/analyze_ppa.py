"""Jalankan dari folder countdown_timer dengan python3 scripts/analyze_ppa.py."""
from pathlib import Path
import csv
import re

root = Path("final_asic")
out = root / "ppa"
out.mkdir(exist_ok=True)
with (root / "reports/metrics.csv").open() as f:
    m = {row[0]: row[1] for row in csv.reader(f) if len(row) == 2}

def number(key):
    return float(m[key])

sdc = (root / "config/countdown_timer_core.sdc").read_text()
period = float(re.search(r"(?m)^create_clock .*?-period\s+([\d.]+)", sdc)[1])
prefix = "timing__setup__ws__corner:"
corners = sorted(k[len(prefix):] for k in m if k.startswith(prefix))
if len(corners) != 9:
    raise SystemExit("Periksa metrics.csv, dibutuhkan 9 corner")
rows = []
for c in corners:
    timing = [number(f"timing__{mode}__{key}__corner:{c}")
              for mode in ("setup", "hold") for key in ("ws", "wns", "tns")]
    path = out / "power" / (c + ".rpt")
    line = next(x for x in path.read_text().splitlines() if x.split()[:1] == ["Total"])
    power = [float(x)*1e6 for x in line.split()[1:5]]
    rows.append([c, *timing, *power])

with (out / "ppa_corners.csv").open("w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["corner","setup_ws_ns","setup_wns_ns","setup_tns_ns",
                     "hold_ws_ns","hold_wns_ns","hold_tns_ns","internal_uW",
                     "switching_uW","leakage_uW","total_uW"])
    writer.writerows(rows)

lines = ["Countdown Timer HMI | PPA pascalayout",
         f"Clock {1000/period:g} MHz ({period:g} ns)"]
for label, i in [("Setup",1),("Hold",4)]:
    r = min(rows, key=lambda x:x[i])
    lines.append(f"{label} slack minimum {r[i]:.6f} ns ({r[0]})")
peak = max(rows, key=lambda r:r[-1])
nom = next(r for r in rows if r[0]=="nom_tt_025C_1v80")
lines += [f"Daya nominal {nom[-1]:.6f} uW",
          f"Daya tertinggi {peak[-1]:.6f} uW ({peak[0]})",
          f"Daya metrics.csv {number('power__total')*1e6:.6f} uW",
          f"Luas standard cell {number('design__instance__area__stdcell')} um2",
          f"Luas core {number('design__core__area')} um2",
          f"Luas die {number('design__die__area')} um2",
          f"Utilisasi {number('design__instance__utilization')*100:.4f}%"]
summary = "\n".join(lines)
(out / "ppa_summary.txt").write_text(summary+"\n")
print(summary)

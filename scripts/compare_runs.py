import json
from pathlib import Path

BASE = Path("docs/optimization")

metrics = {
    "Total Instances":
        "design__instance__count",

    "Standard Cells":
        "design__instance__count__stdcell",

    "Cell Area (um2)":
        "design__instance__area__stdcell",

    "Die Area (um2)":
        "design__die__area",

    "Core Area (um2)":
        "design__core__area",

    "Utilization (%)":
        "design__instance__utilization",

    "Reported Power (uW)":
        "power__total",

    "Setup Slack (ns)":
        "timing__setup__ws",

    "Hold Slack (ns)":
        "timing__hold__ws",

    "Setup Violations":
        "timing__setup_vio__count",

    "Hold Violations":
        "timing__hold_vio__count",

    "Slew Violations":
        "design__max_slew_violation__count",

    "Fanout Violations":
        "design__max_fanout_violation__count",

    "Capacitance Violations":
        "design__max_cap_violation__count",

    "Wire Length (um)":
        "route__wirelength",

    "Total Vias":
        "route__vias",

    "DRC Magic":
        "magic__drc_error__count",

    "DRC KLayout":
        "klayout__drc_error__count",

    "LVS Errors":
        "design__lvs_error__count"
}

runs = {}

for folder in sorted(BASE.glob("run_*")):

    file = folder / "metrics.json"

    if file.exists():
        with file.open() as f:
            runs[folder.name] = json.load(f)

if not runs:
    raise SystemExit("Metrics tidak ditemukan")

print("=" * 75)
print(" COUNTDOWN TIMER ASIC OPTIMIZATION")
print("=" * 75)

print(f"{'PARAMETER':<30}", end="")

for name in runs:
    print(f"{name:>15}", end="")

print()
print("-" * 75)

for label, key in metrics.items():

    print(f"{label:<30}", end="")

    for data in runs.values():

        value = data.get(key)

        if value is None:
            print(f"{'N/A':>15}", end="")
            continue

        if label == "Utilization (%)":
            value *= 100

        if label == "Reported Power (uW)":
            value *= 1_000_000

        if isinstance(value, float):
            print(f"{value:>15.5f}", end="")
        else:
            print(f"{value:>15}", end="")

    print()

print("=" * 75)
from pathlib import Path
from collections import Counter
import os
import re
import csv

ROOT = Path(__file__).resolve().parent.parent

NETLIST = (
    ROOT / "final_asic/netlist/countdown_timer_core.nl.v"
)

SPICE = Path(os.environ["SPICE"])

OUTPUT = ROOT / "final_asic/transistor"
OUTPUT.mkdir(parents=True, exist_ok=True)

if not NETLIST.is_file():
    raise SystemExit("Netlist tidak ditemukan")

if not SPICE.is_file():
    raise SystemExit("Library SPICE tidak ditemukan")

netlist_text = NETLIST.read_text()
spice_text = SPICE.read_text()

# Membaca instance standard cell
netlist_text = re.sub(
    r"/\*.*?\*/|//[^\n]*",
    "",
    netlist_text,
    flags=re.S
)

cells = Counter(
    re.findall(
        r"^\s*(sky130_fd_sc_hd__\w+)\s+\S+\s*\(",
        netlist_text,
        re.M
    )
)

if sum(cells.values()) != 2775 or len(cells) != 55:
    raise SystemExit(
        f"Periksa netlist Run 5: "
        f"{sum(cells.values())} instance, "
        f"{len(cells)} jenis cell"
    )

# Membaca definisi subcircuit SPICE
library = dict(
    re.findall(
        r"^\.subckt\s+(\S+)(.*?)^\.ends",
        spice_text,
        re.I | re.M | re.S
    )
)

total_nmos = 0
total_pmos = 0
total_decap = 0

rows = []

print("=" * 85)
print(" COUNTDOWN TIMER HMI - FINAL TRANSISTOR ANALYSIS")
print("=" * 85)

print(
    f"{'CELL':<40}"
    f"{'QTY':>7}"
    f"{'NMOS':>9}"
    f"{'PMOS':>9}"
    f"{'TOTAL':>10}"
)

print("-" * 85)

for cell, qty in sorted(cells.items()):

    if cell not in library:
        raise SystemExit(f"Cell tidak ditemukan: {cell}")

    body = library[cell]

    if re.search(
        r"\s(?:m|mult|nf)\s*=",
        body,
        re.I
    ):
        raise SystemExit(
            f"Periksa faktor pengali transistor: {cell}"
        )

    nmos = 0
    pmos = 0

    for line in body.splitlines():

        line = line.strip().lower()

        if not line.startswith(("x", "m")):
            continue

        if re.search(
            r"sky130_fd_pr__(?:special_)?nfet_",
            line
        ):
            nmos += 1

        elif re.search(
            r"sky130_fd_pr__(?:special_)?pfet_",
            line
        ):
            pmos += 1

        elif "sky130_fd_pr__res_" in line:
            continue

        else:
            raise SystemExit(
                f"Perangkat belum dikenali: {cell} {line}"
            )

    nm_total = nmos * qty
    pm_total = pmos * qty

    subtotal = nm_total + pm_total

    total_nmos += nm_total
    total_pmos += pm_total

    if "__decap_" in cell:
        total_decap += subtotal

    rows.append([
        cell,
        qty,
        nmos,
        pmos,
        nmos + pmos,
        nm_total,
        pm_total,
        subtotal
    ])

    print(
        f"{cell:<40}"
        f"{qty:>7}"
        f"{nm_total:>9}"
        f"{pm_total:>9}"
        f"{subtotal:>10}"
    )

total = total_nmos + total_pmos
without_decap = total - total_decap

print("=" * 85)
print(f"TOTAL INSTANCES            : {sum(cells.values())}")
print(f"TOTAL CELL TYPES           : {len(cells)}")
print(f"TOTAL NMOS                 : {total_nmos}")
print(f"TOTAL PMOS                 : {total_pmos}")
print(f"DECAP TRANSISTORS          : {total_decap}")
print(f"TRANSISTORS WITHOUT DECAP  : {without_decap}")
print(f"TOTAL TRANSISTORS          : {total}")
print("=" * 85)

report = OUTPUT / "transistor_final.csv"

with report.open("w", newline="") as file:

    writer = csv.writer(file)

    writer.writerow([
        "Cell",
        "Quantity",
        "NMOS per Cell",
        "PMOS per Cell",
        "Transistors per Cell",
        "Total NMOS",
        "Total PMOS",
        "Total Transistors"
    ])

    writer.writerows(rows)

    writer.writerow([
        "TOTAL",
        sum(cells.values()),
        "",
        "",
        "",
        total_nmos,
        total_pmos,
        total
    ])

print(f"Report saved: {report}")
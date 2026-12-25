import os
import re
import csv
import json
from pathlib import Path
from collections import Counter

# =========================================
# KONFIGURASI FILE
# =========================================

NETLIST = Path(
    "synthesis/netlist/countdown_sky130.json"
)

SPICE = Path(os.environ["SPICE"])

REPORT = Path(
    "synthesis/reports/transistor_report.csv"
)

TOP_MODULE = "countdown_timer_core"

# =========================================
# MEMBACA NETLIST JSON
# =========================================

with NETLIST.open() as file:
    data = json.load(file)

cells = data["modules"][TOP_MODULE]["cells"]

cell_counts = Counter(
    cell["type"].lower()
    for cell in cells.values()
    if cell["type"] != "$scopeinfo"
)

# Pastikan semua cell telah dipetakan
for name in cell_counts:
    if not name.startswith("sky130_fd_sc_hd__"):
        raise ValueError(f"Cell belum dipetakan: {name}")

# =========================================
# MEMBACA LIBRARY SPICE
# =========================================

library = {}

current_cell = None

nmos = 0
pmos = 0

models = Counter()

# Gabungkan baris lanjutan SPICE
spice_text = SPICE.read_text()
spice_text = re.sub(r"\r?\n\s*\+", " ", spice_text)

for raw_line in spice_text.splitlines():

    line = raw_line.strip().lower()

    if not line or line.startswith("*"):
        continue

    # Awal definisi standard cell
    if line.startswith(".subckt"):

        current_cell = line.split()[1]

        nmos = 0
        pmos = 0

        continue

    # Akhir definisi standard cell
    if line.startswith(".ends"):

        if current_cell in cell_counts:

            if current_cell in library:
                raise ValueError(
                    f"Definisi ganda: {current_cell}"
                )

            library[current_cell] = (nmos, pmos)

        current_cell = None
        continue

    # Hanya analisis cell yang digunakan
    if current_cell not in cell_counts:
        continue

    # Periksa parameter pengali perangkat
    if re.search(r"\b(m|mult|nf)\s*=", line):
        raise ValueError(
            f"Periksa parameter pengali: {line}"
        )

    # Format transistor SKY130
    if line.startswith(("x", "m")):

        match = re.search(
            r"\bsky130_fd_pr__(?:special_)?"
            r"([np])fet_[a-z0-9_]+",
            line
        )

        if not match:
            raise ValueError(
                f"Model tidak dikenali pada "
                f"{current_cell}: {line}"
            )

        model = match.group(0)
        models[model] += 1

        if match.group(1) == "n":
            nmos += 1

        elif match.group(1) == "p":
            pmos += 1

    elif not line.startswith("."):
        raise ValueError(
            f"Perangkat perlu diperiksa: {line}"
        )

# =========================================
# VALIDASI LIBRARY
# =========================================

missing = set(cell_counts) - set(library)

if missing:
    raise ValueError(
        f"Cell tidak ditemukan dalam SPICE: {missing}"
    )

# Validasi berdasarkan pemeriksaan manual
reference = {
    "sky130_fd_sc_hd__nand2_1": (2, 2),
    "sky130_fd_sc_hd__dfxtp_1": (12, 12)
}

for name, expected in reference.items():
    if name in library and library[name] != expected:
        raise ValueError(
            f"Validasi transistor gagal: {name}"
        )

# =========================================
# PERHITUNGAN TRANSISTOR
# =========================================

total_nmos = 0
total_pmos = 0
total_cells = 0

results = []

for name, quantity in sorted(cell_counts.items()):

    n, p = library[name]

    if n + p == 0:
        raise ValueError(
            f"Cell tanpa transistor: {name}"
        )

    nmos_total = n * quantity
    pmos_total = p * quantity

    transistor_total = nmos_total + pmos_total

    total_nmos += nmos_total
    total_pmos += pmos_total
    total_cells += quantity

    results.append([
        name,
        quantity,
        n,
        p,
        n + p,
        nmos_total,
        pmos_total,
        transistor_total
    ])

total_transistors = total_nmos + total_pmos

# =========================================
# MENYIMPAN LAPORAN CSV
# =========================================

REPORT.parent.mkdir(
    parents=True,
    exist_ok=True
)

with REPORT.open("w", newline="") as file:

    writer = csv.writer(file)

    writer.writerow([
        "Standard Cell",
        "Quantity",
        "NMOS per Cell",
        "PMOS per Cell",
        "Transistors per Cell",
        "Total NMOS",
        "Total PMOS",
        "Total Transistors"
    ])

    writer.writerows(results)

    writer.writerow([
        "TOTAL",
        total_cells,
        "",
        "",
        "",
        total_nmos,
        total_pmos,
        total_transistors
    ])

# =========================================
# MENAMPILKAN HASIL
# =========================================

print("=" * 78)
print(" COUNTDOWN TIMER - TRANSISTOR ANALYSIS")
print("=" * 78)

print(
    f"{'CELL':<38}"
    f"{'QTY':>6}"
    f"{'NMOS':>8}"
    f"{'PMOS':>8}"
    f"{'TOTAL':>10}"
)

print("-" * 78)

for row in results:

    print(
        f"{row[0]:<38}"
        f"{row[1]:>6}"
        f"{row[5]:>8}"
        f"{row[6]:>8}"
        f"{row[7]:>10}"
    )

print("=" * 78)

print("TOTAL STANDARD CELLS :", total_cells)
print("TOTAL CELL TYPES     :", len(cell_counts))
print("TOTAL NMOS           :", total_nmos)
print("TOTAL PMOS           :", total_pmos)
print("TOTAL TRANSISTORS    :", total_transistors)

print("=" * 78)

print("Report saved:", REPORT)
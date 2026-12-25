#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

mkdir -p build
mkdir -p synthesis/netlist
mkdir -p synthesis/reports

: "${LIB_DIR:?Atur LIB_DIR terlebih dahulu}"

export LIBERTY_FILE="$LIB_DIR/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"

if [ ! -f "$LIBERTY_FILE" ]; then
    echo "Library Liberty tidak ditemukan"
    exit 1
fi

python3 - <<'PY'
from pathlib import Path
import os

template = Path(
    "synthesis/scripts/synth_sky130.ys.in"
).read_text()

library = os.environ["LIBERTY_FILE"]

output = template.replace(
    "@LIBERTY_FILE@",
    '"' + library + '"'
)

Path("build/synth_sky130.ys").write_text(output)
PY

echo "Running SKY130 synthesis"

yosys -s build/synth_sky130.ys \
    2>&1 | tee synthesis/reports/yosys_sky130.log

echo "Synthesis completed"

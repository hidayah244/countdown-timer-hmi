#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

mkdir -p build
mkdir -p docs/logs
mkdir -p docs/waveforms

PASS=0
FAIL=0

echo "========================================"
echo " COUNTDOWN TIMER REGRESSION TEST"
echo "========================================"

# Membuat ulang Golden Model
python3 tb/golden_model.py

# Daftar seluruh testbench
TESTS=(
    tb_clock_enable
    tb_countdown_counter
    tb_fsm_controller
    tb_timer_integration
    tb_binary_to_bcd
    tb_seven_segment_decoder
    tb_display_scanner
    tb_button_conditioner
    tb_countdown_timer_core
    tb_golden_model
)

for TB in "${TESTS[@]}"
do

    echo ""
    echo "Running: $TB"

    # Kompilasi
    if ! iverilog -g2012 -Wall \
        -s "$TB" \
        -o "build/$TB" \
        src/*.sv "tb/$TB.sv" \
        > "docs/logs/${TB}_compile.log" 2>&1
    then

        echo "[FAIL] $TB - Compile error"

        cat "docs/logs/${TB}_compile.log"

        FAIL=$((FAIL + 1))
        continue

    fi

    # Simulasi
    if timeout 30s vvp "build/$TB" \
        > "docs/logs/${TB}.log" 2>&1
    then

        echo "[PASS] $TB"

        PASS=$((PASS + 1))

    else

        echo "[FAIL] $TB - Simulation error"

        cat "docs/logs/${TB}.log"

        FAIL=$((FAIL + 1))

    fi

    # Simpan waveform
    if [ -f "${TB}.vcd" ]; then
        cp "${TB}.vcd" docs/waveforms/
    fi

done

echo ""
echo "========================================"
echo " REGRESSION TEST SUMMARY"
echo "========================================"

echo "TOTAL TESTBENCH : ${#TESTS[@]}"
echo "PASS            : $PASS"
echo "FAIL            : $FAIL"

echo "========================================"

if [ "$FAIL" -eq 0 ]; then

    echo "ALL REGRESSION TESTS PASSED"

else

    echo "REGRESSION TEST FAILED"
    exit 1

fi
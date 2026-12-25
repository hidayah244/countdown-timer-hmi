#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p gls/{tb,logs,waveforms,build}
lib="${LIB_DIR:-$HOME/.ciel/ciel/sky130/versions/8afc8346a57fe1ab7934ba5a6056ea8b43078e71/sky130A/libs.ref/sky130_fd_sc_hd}/verilog"
nl=final_asic/netlist/countdown_timer_core.nl.v
for f in "$lib/primitives.v" "$lib/sky130_fd_sc_hd.v" "$nl"; do
  [[ -s "$f" ]] || { echo "File tidak ditemukan: $f"; exit 1; }
done
mode=${1:-quick}
case "$mode" in
  quick|long) ;;
  *) echo "Gunakan quick atau long"; exit 2 ;;
esac
# Hanya nama modul pada salinan sementara yang berubah.
sed -E 's/^(\s*module\s+)countdown_timer_core\b/\1timer_gate/' "$nl" > gls/build/timer_gate.v
cat > gls/tb/tb_run5_compare.sv <<'SV'
`timescale 1ns/1ps
module tb_run5_compare;
  reg clk=0, reset=0, start=0, pause=0, resume=0;
  wire [6:0] rs, gs;
  wire [1:0] rd, gd;
  countdown_timer_core rtl(.clk(clk),.reset(reset),.start(start),.pause(pause),
    .resume(resume),.seg(rs),.digit_select(rd));
  timer_gate gate(.clk(clk),.reset(reset),.start(start),.pause(pause),
    .resume(resume),.seg(gs),.digit_select(gd));
  always #50 clk=~clk;
  integer cycles=0;
  reg [1:0] tens=0, ones=0;
  reg five=0, nine=0;
  task automatic check_cycles(input integer n, input integer expected);
    repeat(n) begin
      @(negedge clk);
      cycles=cycles+1;
      if ((^{gs,gd})===1'bx || {rs,rd}!=={gs,gd} ||
          (gd!==2'b01 && gd!==2'b10))
        $fatal(1,"cycle %d RTL=%b/%b GLS=%b/%b",cycles,rs,rd,gs,gd);
      if (expected==60) begin
        case(gs)
          7'b1011111: tens=gd;
          7'b1111110: ones=gd;
          default: $fatal(1,"Expected 60, seg=%b",gs);
        endcase
        if (tens!=0 && tens==ones) $fatal(1,"Digit selection error");
      end
      if (expected==59) begin
        if (gd==tens && gs==7'b1011011) five=1;
        else if (gd==ones && gs==7'b1111011) nine=1;
        else $fatal(1,"Expected 59, seg=%b digit=%b",gs,gd);
      end
    end
  endtask
  initial begin
    $dumpfile("gls/waveforms/run5_quick.vcd");
    $dumpvars(1,tb_run5_compare);
    #5 reset=1;
    repeat(10) @(negedge clk);
    reset=0;
    check_cycles(12000,60);
    if (!tens || !ones || tens==ones) $fatal(1,"Missing digit");
    $display("PASS display 60, tens=%b ones=%b",tens,ones);
    start=1;
    check_cycles(110000,60);
    start=0;
    check_cycles(12000,60);
    if ($test$plusargs("long")) begin
      $dumpoff;
      $display("Testing pause/resume. Please wait.");
      pause=1;
      check_cycles(110000,60);
      pause=0;
      check_cycles(10100000,60);
      $display("PASS paused at 60");
      resume=1;
      check_cycles(110000,-1);
      resume=0;
      check_cycles(10000000,-1);
      check_cycles(12000,59);
      if (!five || !nine) $fatal(1,"Missing digit in 59");
      $display("PASS resumed to 59");
    end
    reset=1;
    check_cycles(10,-1);
    reset=0;
    check_cycles(12000,60);
    $display("PASS Run 5 RTL vs GLS, checked %0d cycles",cycles);
    $finish;
  end
endmodule
SV
iverilog -g2012 -DFUNCTIONAL '-DUNIT_DELAY=#0' -s tb_run5_compare  -o gls/build/run5_compare "$lib/primitives.v" "$lib/sky130_fd_sc_hd.v"  src/*.sv gls/build/timer_gate.v gls/tb/tb_run5_compare.sv  2>&1 | tee gls/logs/run5_compile.log
vvp gls/build/run5_compare "+$mode" 2>&1 | tee "gls/logs/run5_$mode.log"

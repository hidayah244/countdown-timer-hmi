`timescale 1ns/1ps

module tb_countdown_counter;

logic clk = 0;
    logic reset = 1;
    logic load = 0;
    logic enable = 0;
    logic tick_1s = 0;

    logic [5:0] count;

    always #5 clk = ~clk;

countdown_counter uut (
        .clk(clk),
        .reset(reset),
        .load(load),
        .enable(enable),
        .tick_1s(tick_1s),
        .count(count)
    );

// Memberikan satu pulsa tick
    task automatic pulse_tick;
        begin
            @(negedge clk);
            tick_1s = 1;

@(posedge clk);
            #1;

@(negedge clk);
            tick_1s = 0;
        end
    endtask

initial begin
        $dumpfile("tb_countdown_counter.vcd");
        $dumpvars(0, tb_countdown_counter);

// 1. Uji reset
        repeat (2) @(posedge clk);
        #1;

if (count !== 6'd60)
            $fatal(1, "FAIL: Reset tidak memuat 60");

        $display("PASS: Reset menghasilkan 60");

        reset = 0;

// 2. Uji counter dalam kondisi disable
        pulse_tick();

if (count !== 6'd60)
            $fatal(1, "FAIL: Counter berubah saat disable");

        $display("PASS: Counter tidak berubah saat disable");

// 3. Uji hitung mundur
        enable = 1;
        pulse_tick();

if (count !== 6'd59)
            $fatal(1, "FAIL: Counter tidak berubah menjadi 59");

        $display("PASS: Counter berhasil menjadi 59");

// 4. Uji sampai 00
        repeat (59)
            pulse_tick();

if (count !== 6'd0)
            $fatal(1, "FAIL: Counter tidak berhenti di 00");

        $display("PASS: Counter berhasil mencapai 00");

// 5. Pastikan tidak terjadi underflow
        pulse_tick();

if (count !== 6'd0)
            $fatal(1, "FAIL: Counter melewati 00");

$display("PASS: Counter tetap 00");
        $display("SEMUA PENGUJIAN BERHASIL");

$finish;
    end

endmodule

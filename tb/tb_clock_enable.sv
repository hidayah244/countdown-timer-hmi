`timescale 1ns/1ps

module tb_clock_enable;

    logic clk = 0;
    logic reset = 1;
    logic enable = 0;
    logic load = 0;

    logic tick_1s;
    logic scan_toggle;

    integer tick_count = 0;
    integer scan_count = 0;

    logic previous_scan;

    always #5 clk = ~clk;

    clock_enable #(
        .CLK_HZ(10),
        .SCAN_TOGGLE_HZ(2)
    ) uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .load(load),
        .tick_1s(tick_1s),
        .scan_toggle(scan_toggle)
    );

    // Menghitung pulsa yang diterima counter
    always @(posedge clk) begin
        if (reset)
            tick_count <= 0;
        else if (tick_1s)
            tick_count <= tick_count + 1;
    end

    task automatic wait_cycles(input integer n);
        begin
            repeat (n) @(posedge clk);
            #1;
        end
    endtask

    initial begin

        $dumpfile("tb_clock_enable.vcd");
        $dumpvars(0, tb_clock_enable);

        // 1. Reset
        wait_cycles(3);

        if (tick_1s !== 0 || scan_toggle !== 0)
            $fatal(1, "FAIL: Reset");

        $display("PASS: Reset berhasil");

        reset = 0;

        // 2. Kondisi disable
        wait_cycles(20);

        if (tick_count != 0)
            $fatal(1, "FAIL: Tick saat disable");

        $display("PASS: Tidak ada tick saat disable");

        // 3. Pengujian tiga pulsa
        enable = 1;

        wait_cycles(30);

        if (tick_count != 3)
            $fatal(1, "FAIL: Jumlah tick salah");

        $display("PASS: Tiga tick berhasil");

        // 4. Pause pada pertengahan waktu
        wait_cycles(5);
        enable = 0;

        wait_cycles(20);

        if (tick_count != 3)
            $fatal(1, "FAIL: Tick saat Pause");

        $display("PASS: Pause berhasil");

        // 5. Resume
        enable = 1;

        wait_cycles(4);

        if (tick_count != 3)
            $fatal(1, "FAIL: Tick terlalu cepat");

        wait_cycles(1);

        if (tick_count != 4)
            $fatal(1, "FAIL: Resume");

        $display("PASS: Resume berhasil");

        // 6. Display scanner saat pause
        enable = 0;
        previous_scan = scan_toggle;

        wait_cycles(5);

        if (scan_toggle === previous_scan)
            $fatal(1, "FAIL: Scanner berhenti");

        $display("PASS: Scanner tetap berjalan");

        // 7. Pengujian load
        load = 1;
        wait_cycles(2);
        load = 0;

        if (uut.sec_count !== 0)
            $fatal(1, "FAIL: Load");

        $display("PASS: Load berhasil");

        $display("SEMUA PENGUJIAN CLOCK ENABLE BERHASIL");

        $finish;

    end

endmodule
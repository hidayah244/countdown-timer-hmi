`timescale 1ns/1ps

module tb_countdown_timer_core;

    logic clk = 0;
    logic reset = 1;
    logic start = 0;
    logic pause = 0;
    logic resume = 0;

    logic [6:0] seg;
    logic [1:0] digit_select;

    logic [5:0] saved_count;

    always #5 clk = ~clk;

    countdown_timer_core #(
        .CLK_HZ(20),
        .SCAN_TOGGLE_HZ(4),
        .DEBOUNCE_CYCLES(3)
    ) uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .pause(pause),
        .resume(resume),
        .seg(seg),
        .digit_select(digit_select)
    );

    task automatic wait_cycles(input integer n);
        begin
            repeat (n) @(posedge clk);
            #1;
        end
    endtask

    // Batas waktu apabila simulasi macet
    initial begin
        #30000;
        $fatal(1, "FAIL: Simulation timeout");
    end

    initial begin

        $dumpfile("tb_countdown_timer_core.vcd");
        $dumpvars(0, tb_countdown_timer_core);

        // 1. Reset
        wait_cycles(5);
        reset = 0;
        wait_cycles(5);

        if (uut.count !== 6'd60 ||
            uut.state !== 2'b00)
            $fatal(1, "FAIL: Reset");

        $display("PASS: Reset menghasilkan 60");

        // 2. Pengujian bouncing Start
        start = 1;
        wait_cycles(1);

        start = 0;
        wait_cycles(6);

        if (uut.state !== 2'b00)
            $fatal(1, "FAIL: Bouncing Start");

        $display("PASS: Bouncing Start disaring");

        // 3. Tekan Start
        start = 1;
        wait_cycles(8);
        start = 0;

        if (uut.state !== 2'b01)
            $fatal(1, "FAIL: Start");

        $display("PASS: Timer RUNNING");

        // 4. Countdown berjalan
        wait_cycles(60);

        if (uut.count !== 6'd57)
            $fatal(1, "FAIL: Countdown");

        $display("PASS: Countdown menjadi %0d",
                 uut.count);

        // 5. Tekan Pause
        pause = 1;
        wait_cycles(8);
        pause = 0;

        if (uut.state !== 2'b10)
            $fatal(1, "FAIL: Pause");

        saved_count = uut.count;

        $display("PASS: Timer PAUSED pada %0d",
                 saved_count);

        // 6. Pastikan angka tidak berubah
        wait_cycles(100);

        if (uut.count !== saved_count)
            $fatal(1, "FAIL: Counter saat PAUSED");

        $display("PASS: Nilai tetap saat Pause");

        // 7. Tekan Resume
        resume = 1;
        wait_cycles(8);
        resume = 0;

        if (uut.state !== 2'b01)
            $fatal(1, "FAIL: Resume");

        $display("PASS: Timer kembali RUNNING");

        // 8. Pastikan countdown berlanjut
        wait_cycles(20);

        if (uut.count !== saved_count - 1'b1)
            $fatal(1, "FAIL: Countdown setelah Resume");

        $display("PASS: Countdown berlanjut");

        // 9. Tunggu sampai DONE
        wait (uut.state === 2'b11);
        #1;

        if (uut.count !== 6'd0)
            $fatal(1, "FAIL: DONE");

        $display("PASS: Timer mencapai 00");

        // 10. Cek tampilan angka 00
        wait_cycles(10);

        if (seg !== 7'b1111110)
            $fatal(1, "FAIL: Display 00");

        $display("PASS: Display angka 0 sesuai");

        // 11. Pastikan tidak underflow
        wait_cycles(40);

        if (uut.count !== 6'd0)
            $fatal(1, "FAIL: Underflow");

        $display("PASS: Tidak terjadi underflow");

        // 12. Reset kembali ke awal
        reset = 1;
        wait_cycles(5);

        if (uut.count !== 6'd60 ||
            uut.state !== 2'b00)
            $fatal(1, "FAIL: Reset akhir");

        $display("PASS: Reset kembali ke 60");

        $display("================================");
        $display("SEMUA PENGUJIAN TOP LEVEL BERHASIL");
        $display("================================");

        $finish;

    end

endmodule
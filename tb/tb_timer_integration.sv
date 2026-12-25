`timescale 1ns/1ps

module tb_timer_integration;

    logic clk = 0;
    logic reset = 1;
    logic start = 0;
    logic pause = 0;
    logic resume = 0;

    logic [5:0] count;
    logic [1:0] state;
    logic tick_1s;
    logic scan_toggle;

    always #5 clk = ~clk;

    // Parameter diperkecil untuk simulasi
    timer_core #(
        .CLK_HZ(10),
        .SCAN_TOGGLE_HZ(2)
    ) uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .pause(pause),
        .resume(resume),
        .count(count),
        .state(state),
        .tick_1s(tick_1s),
        .scan_toggle(scan_toggle)
    );

    // Menunggu sejumlah siklus clock
    task automatic wait_cycles(input integer n);
        begin
            repeat (n) @(posedge clk);
            #1;
        end
    endtask

    // Memeriksa nilai counter dan state
    task automatic check_timer(
        input logic [5:0] expected_count,
        input logic [1:0] expected_state
    );
        begin
            if (count !== expected_count ||
                state !== expected_state)
                $fatal(1,
                    "FAIL: count=%0d state=%b, expected=%0d %b",
                    count, state,
                    expected_count, expected_state);

            $display("PASS: count=%0d state=%b",
                     count, state);
        end
    endtask

    initial begin
        $dumpfile("tb_timer_integration.vcd");
        $dumpvars(0, tb_timer_integration);

        // 1. Pengujian reset
        wait_cycles(2);
        check_timer(60, 2'b00);

        reset = 0;

        // 2. Pengujian Start
        start = 1;
        wait_cycles(1);
        start = 0;

        check_timer(60, 2'b01);

        // 3. Countdown menjadi 59
        wait_cycles(10);
        check_timer(59, 2'b01);

        // 4. Countdown menjadi 58
        wait_cycles(10);
        check_timer(58, 2'b01);

        // 5. Berjalan setengah detik
        wait_cycles(5);

        // 6. Tekan Pause
        pause = 1;
        wait_cycles(1);
        pause = 0;

        check_timer(58, 2'b10);

        // 7. Tunggu tiga detik simulasi
        wait_cycles(30);
        check_timer(58, 2'b10);

        // 8. Tekan Resume
        resume = 1;
        wait_cycles(1);
        resume = 0;

        check_timer(58, 2'b01);

        // 9. Pastikan pecahan waktu tersimpan
        wait_cycles(4);
        check_timer(58, 2'b01);

        wait_cycles(1);
        check_timer(57, 2'b01);

        // 10. Countdown sampai 00
        wait_cycles(570);
        check_timer(0, 2'b11);

        // 11. Pastikan tetap 00
        wait_cycles(20);
        check_timer(0, 2'b11);

        // 12. Reset kembali ke 60
        reset = 1;
        wait_cycles(1);
        check_timer(60, 2'b00);

        $display("SEMUA PENGUJIAN INTEGRASI BERHASIL");

        $finish;
    end

endmodule
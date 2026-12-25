`timescale 1ns/1ps

module tb_button_conditioner;

    logic clk = 0;
    logic reset = 1;
    logic button_in = 0;

    logic button_level;
    logic button_pulse;

    integer pulse_count = 0;

    always #5 clk = ~clk;

    button_conditioner #(
        .DEBOUNCE_CYCLES(4)
    ) uut (
        .clk(clk),
        .reset(reset),
        .button_in(button_in),
        .button_level(button_level),
        .button_pulse(button_pulse)
    );

    // Menghitung jumlah pulsa
    always @(posedge clk) begin
        if (reset)
            pulse_count <= 0;
        else if (button_pulse)
            pulse_count <= pulse_count + 1;
    end

    // Menunggu sejumlah siklus
    task automatic wait_cycles(input integer n);
        begin
            repeat (n) @(posedge clk);
            #1;
        end
    endtask

    initial begin

        $dumpfile("tb_button_conditioner.vcd");
        $dumpvars(0, tb_button_conditioner);

        // 1. Reset
        wait_cycles(3);

        if (button_level !== 0 ||
            button_pulse !== 0)
            $fatal(1, "FAIL: Reset");

        $display("PASS: Reset berhasil");

        reset = 0;

        // 2. Simulasi bouncing
        button_in = 1;
        wait_cycles(1);

        button_in = 0;
        wait_cycles(1);

        button_in = 1;
        wait_cycles(1);

        button_in = 0;
        wait_cycles(5);

        if (button_level !== 0 ||
            pulse_count != 0)
            $fatal(1, "FAIL: Bouncing terbaca");

        $display("PASS: Bouncing berhasil disaring");

        // 3. Tombol ditekan stabil
        button_in = 1;
        wait_cycles(8);

        if (button_level !== 1 ||
            pulse_count != 1)
            $fatal(1, "FAIL: Tombol tidak terbaca");

        $display("PASS: Tombol berhasil ditekan");

        // 4. Tombol ditahan
        wait_cycles(15);

        if (pulse_count != 1 ||
            button_pulse !== 0)
            $fatal(1, "FAIL: Pulsa berulang");

        $display("PASS: Tidak ada pulsa berulang");

        // 5. Tombol dilepas
        button_in = 0;
        wait_cycles(8);

        if (button_level !== 0 ||
            pulse_count != 1)
            $fatal(1, "FAIL: Tombol gagal dilepas");

        $display("PASS: Tombol berhasil dilepas");

        // 6. Tombol ditekan kembali
        button_in = 1;
        wait_cycles(8);

        if (button_level !== 1 ||
            pulse_count != 2)
            $fatal(1, "FAIL: Penekanan kedua");

        $display("PASS: Penekanan kedua berhasil");

        $display("--------------------------------");
        $display("TOTAL PULSA: %0d", pulse_count);
        $display("SEMUA PENGUJIAN BUTTON BERHASIL");
        $display("--------------------------------");

        $finish;

    end

endmodule
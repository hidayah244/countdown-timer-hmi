`timescale 1ns/1ps

module tb_display_scanner;

    logic scan_toggle;
    logic [3:0] tens;
    logic [3:0] ones;

    logic [3:0] selected_bcd;
    logic [1:0] digit_select;

    integer i;
    integer test_count = 0;

    display_scanner uut (
        .scan_toggle(scan_toggle),
        .tens(tens),
        .ones(ones),
        .selected_bcd(selected_bcd),
        .digit_select(digit_select)
    );

    initial begin

        $dumpfile("tb_display_scanner.vcd");
        $dumpvars(0, tb_display_scanner);

        // Pengujian angka 60 sampai 00
        for (i = 60; i >= 0; i = i - 1) begin

            tens = i / 10;
            ones = i % 10;

            // Pengujian digit puluhan
            scan_toggle = 0;

            #10;

            if (selected_bcd !== tens ||
                digit_select !== 2'b10)

                $fatal(1,
                    "FAIL: Digit puluhan pada angka %0d",
                    i);

            $display(
                "PASS: Angka=%0d Puluhan=%0d Digit=%b",
                i, selected_bcd, digit_select
            );

            test_count = test_count + 1;

            // Pengujian digit satuan
            scan_toggle = 1;

            #10;

            if (selected_bcd !== ones ||
                digit_select !== 2'b01)

                $fatal(1,
                    "FAIL: Digit satuan pada angka %0d",
                    i);

            $display(
                "PASS: Angka=%0d Satuan=%0d Digit=%b",
                i, selected_bcd, digit_select
            );

            test_count = test_count + 1;

        end

        $display("--------------------------------");
        $display("TOTAL PENGUJIAN: %0d", test_count);
        $display("SEMUA PENGUJIAN SCANNER BERHASIL");
        $display("--------------------------------");

        $finish;

    end

endmodule
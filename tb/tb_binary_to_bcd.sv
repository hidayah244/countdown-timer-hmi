`timescale 1ns/1ps

module tb_binary_to_bcd;

    logic [5:0] binary;
    logic [3:0] tens;
    logic [3:0] ones;

    integer i;
    integer expected_tens;
    integer expected_ones;
    integer test_count = 0;

    binary_to_bcd uut (
        .binary(binary),
        .tens(tens),
        .ones(ones)
    );

    initial begin

        $dumpfile("tb_binary_to_bcd.vcd");
        $dumpvars(0, tb_binary_to_bcd);

        // Menguji seluruh kemungkinan input 6 bit
        for (i = 63; i >= 0; i = i - 1) begin

            binary = i[5:0];

            #10;

            expected_tens = i / 10;
            expected_ones = i % 10;

            if (tens !== expected_tens[3:0] ||
                ones !== expected_ones[3:0]) begin

                $fatal(1,
                    "FAIL: Binary=%0d Tens=%0d Ones=%0d",
                    binary, tens, ones);

            end

            else begin

                $display(
                    "PASS: Binary=%0d Tens=%0d Ones=%0d",
                    binary, tens, ones
                );

                test_count = test_count + 1;

            end

        end

        $display("--------------------------------");
        $display("TOTAL PENGUJIAN: %0d", test_count);
        $display("SEMUA PENGUJIAN BCD BERHASIL");
        $display("--------------------------------");

        $finish;

    end

endmodule
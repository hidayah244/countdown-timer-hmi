`timescale 1ns/1ps

module tb_seven_segment_decoder;

    logic [3:0] bcd;
    logic [6:0] seg;

    integer test_count = 0;
    integer i;

    seven_segment_decoder uut (
        .bcd(bcd),
        .seg(seg)
    );

    // Task pengujian otomatis
    task automatic check_digit(
        input logic [3:0] digit,
        input logic [6:0] expected
    );

        begin

            bcd = digit;

            #10;

            if (seg !== expected) begin

                $fatal(1,
                    "FAIL: BCD=%0d SEG=%b Expected=%b",
                    bcd, seg, expected);

            end

            else begin

                $display(
                    "PASS: BCD=%0d SEG=%b",
                    bcd, seg
                );

                test_count = test_count + 1;

            end

        end

    endtask

    initial begin

        $dumpfile("tb_seven_segment_decoder.vcd");
        $dumpvars(0, tb_seven_segment_decoder);

        // Pengujian angka 0 sampai 9
        check_digit(0, 7'b1111110);
        check_digit(1, 7'b0110000);
        check_digit(2, 7'b1101101);
        check_digit(3, 7'b1111001);
        check_digit(4, 7'b0110011);
        check_digit(5, 7'b1011011);
        check_digit(6, 7'b1011111);
        check_digit(7, 7'b1110000);
        check_digit(8, 7'b1111111);
        check_digit(9, 7'b1111011);

        // Pengujian input tidak valid
        for (i = 10; i <= 15; i = i + 1)
            check_digit(i[3:0], 7'b0000000);

        $display("--------------------------------");
        $display("TOTAL PENGUJIAN: %0d", test_count);
        $display("SEMUA PENGUJIAN DECODER BERHASIL");
        $display("--------------------------------");

        $finish;

    end

endmodule
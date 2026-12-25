`timescale 1ns/1ps

module tb_gls_sdf;

    logic clk = 0;
    logic reset = 0;
    logic start = 0;
    logic pause = 0;
    logic resume = 0;

    wire [6:0] seg;
    wire [1:0] digit_select;

    integer cycles = 0;
    integer errors = 0;

    logic seen_six = 0;
    logic seen_zero = 0;

    countdown_timer_core uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .pause(pause),
        .resume(resume),
        .seg(seg),
        .digit_select(digit_select)
    );

    // Clock 10 MHz
    always #50 clk = ~clk;

    // Anotasi delay SDF
    initial begin
        if ($test$plusargs("SDF")) begin

            $display("Memulai anotasi SDF");

            $sdf_annotate(
                "final_asic/sdf/nom_tt_025C_1v80/countdown_timer_core__nom_tt_025C_1v80.sdf",
                uut
            );

            $display("Pemanggilan anotasi SDF selesai");

        end
    end

    initial begin

        if ($test$plusargs("SDF"))
            $dumpfile("gls/sdf/waveforms/with_sdf.vcd");
        else
            $dumpfile("gls/sdf/waveforms/without_sdf.vcd");

        $dumpvars(1, tb_gls_sdf);

        #5;
        reset = 1;

        repeat (20) @(negedge clk);

        reset = 0;

        // Menunggu output stabil
        repeat (20) @(negedge clk);

        // Memeriksa display angka 60
        repeat (12000) begin

            @(negedge clk);

            cycles = cycles + 1;

            if ((^{seg, digit_select}) === 1'bx) begin

                errors = errors + 1;

            end
            else if (
                digit_select == 2'b10 &&
                seg == 7'b1011111
            ) begin

                seen_six = 1;

            end
            else if (
                digit_select == 2'b01 &&
                seg == 7'b1111110
            ) begin

                seen_zero = 1;

            end
            else begin

                errors = errors + 1;

            end

        end

        $display("=================================");
        $display("GLS DISPLAY TEST");
        $display("Cycles     : %0d", cycles);
        $display("Errors     : %0d", errors);
        $display("Digit 6    : %0d", seen_six);
        $display("Digit 0    : %0d", seen_zero);
        $display("=================================");

        if (errors != 0 || !seen_six || !seen_zero)
            $fatal(1, "FAIL: Display tidak sesuai");

        $display("PASS: Display 60");

        $finish;

    end

endmodule
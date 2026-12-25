`timescale 1ns/1ps

module tb_golden_model;

    logic clk = 0;
    logic reset = 1;
    logic start = 0;
    logic pause = 0;
    logic resume = 0;

    logic [5:0] count;
    logic [1:0] state;
    logic tick_1s;
    logic scan_toggle;

    integer file;
    integer result;
    integer total = 0;
    integer errors = 0;

    integer expected_count;
    integer expected_state;

    always #5 clk = ~clk;

    timer_core #(
        .CLK_HZ(20),
        .SCAN_TOGGLE_HZ(4)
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

    initial begin

        $dumpfile("tb_golden_model.vcd");
        $dumpvars(0, tb_golden_model);

        file = $fopen(
            "build/golden_vectors.txt", "r"
        );

        if (file == 0)
            $fatal(1, "File golden model tidak ditemukan");

        while (!$feof(file)) begin

            result = $fscanf(
                file,
                "%d %d %d %d %d %d",
                reset, start, pause, resume,
                expected_count, expected_state
            );

            if (result == 6) begin

                @(posedge clk);
                #1;

                total = total + 1;

                if (count !== expected_count[5:0] ||
                    state !== expected_state[1:0]) begin

                    errors = errors + 1;

                    $display(
                        "FAIL cycle=%0d count=%0d expected=%0d state=%0d expected_state=%0d",
                        total, count, expected_count,
                        state, expected_state
                    );

                end

            end
            else if ((result == 0 || result == -1) &&
         $feof(file)) begin

    $display("Akhir file Golden Model tercapai");

end
else begin

    $fatal(1,
        "Format salah setelah vector %0d, result=%0d",
        total, result);

end

        end

        $fclose(file);

        if (total != 1508)
             $fatal(1,
                 "Jumlah vector salah: %0d, seharusnya 1508",
                     total);

        $display("================================");
        $display("GOLDEN MODEL VERIFICATION");
        $display("TOTAL TEST : %0d", total);
        $display("PASS       : %0d", total-errors);
        $display("FAIL       : %0d", errors);
        $display("================================");

        if (errors == 0)
            $display("VERIFIKASI GOLDEN MODEL BERHASIL");
        else
            $fatal(1, "VERIFIKASI GAGAL");

        $finish;

    end

endmodule
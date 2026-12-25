`timescale 1ns/1ps

module tb_fsm_controller;

    logic clk = 0;
    logic reset = 1;
    logic start = 0;
    logic pause = 0;
    logic resume = 0;
    logic tick_1s = 0;

    logic [5:0] count = 6'd60;

    logic enable;
    logic load;
    logic [1:0] state;

    always #5 clk = ~clk;

    fsm_controller uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .pause(pause),
        .resume(resume),
        .tick_1s(tick_1s),
        .count(count),
        .enable(enable),
        .load(load),
        .state(state)
    );

    // Pemeriksaan hasil FSM
    task automatic check_state(
        input logic [1:0] expected_state,
        input logic expected_enable,
        input logic expected_load
    );
        begin
            @(posedge clk);
            #1;

            if (state !== expected_state ||
                enable !== expected_enable ||
                load !== expected_load)
                $fatal(1,
                    "FAIL: state=%b enable=%b load=%b",
                    state, enable, load);

            $display("PASS: state=%b enable=%b load=%b",
                     state, enable, load);
        end
    endtask

    initial begin
        $dumpfile("tb_fsm_controller.vcd");
        $dumpvars(0, tb_fsm_controller);

        // 1. Reset menuju IDLE
        check_state(2'b00, 0, 1);

        reset = 0;

        // 2. Start menuju RUNNING
        start = 1;
        check_state(2'b01, 1, 0);
        start = 0;

        // 3. Pause menuju PAUSED
        count = 6'd45;
        pause = 1;
        check_state(2'b10, 0, 0);
        pause = 0;

        // 4. Tetap PAUSED ketika menerima tick
        tick_1s = 1;
        check_state(2'b10, 0, 0);
        tick_1s = 0;

        // 5. Resume menuju RUNNING
        resume = 1;
        check_state(2'b01, 1, 0);
        resume = 0;

        // 6. Hitungan terakhir menuju DONE
        count = 6'd1;
        tick_1s = 1;
        check_state(2'b11, 0, 0);

        tick_1s = 0;
        count = 6'd0;

        // 7. Start diabaikan saat DONE
        start = 1;
        check_state(2'b11, 0, 0);
        start = 0;

        // 8. Reset kembali ke IDLE
        reset = 1;
        check_state(2'b00, 0, 1);

        $display("SEMUA PENGUJIAN FSM BERHASIL");

        $finish;
    end

endmodule
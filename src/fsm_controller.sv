`timescale 1ns/1ps

module fsm_controller (
    input  logic clk,
    input  logic reset,
    input  logic start,
    input  logic pause,
    input  logic resume,
    input  logic tick_1s,
    input  logic [5:0] count,

    output logic enable,
    output logic load,
    output logic [1:0] state
);

    // Deklarasi empat state
    localparam logic [1:0]
        IDLE    = 2'b00,
        RUNNING = 2'b01,
        PAUSED  = 2'b10,
        DONE    = 2'b11;

    logic [1:0] next_state;

    // Register state
    always_ff @(posedge clk) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    // Logika perpindahan state
    always_comb begin
        next_state = state;

        case (state)

            IDLE: begin
                if (start)
                    next_state = RUNNING;
            end

            RUNNING: begin
                if (count == 6'd0)
                    next_state = DONE;
                else if (pause)
                    next_state = PAUSED;
                else if (tick_1s && count == 6'd1)
                    next_state = DONE;
            end

            PAUSED: begin
                if (resume)
                    next_state = RUNNING;
            end

            DONE: begin
                next_state = DONE;
            end

            default: begin
                next_state = IDLE;
            end

        endcase
    end

    // Logika output
    always_comb begin
        enable = (state == RUNNING) && !pause && !reset;
        load   = (state == IDLE);
    end

endmodule

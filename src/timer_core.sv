`timescale 1ns/1ps

module timer_core #(
    parameter integer CLK_HZ = 10_000_000,
    parameter integer SCAN_TOGGLE_HZ = 2_000
)(
    input  logic clk,
    input  logic reset,
    input  logic start,
    input  logic pause,
    input  logic resume,

    output logic [5:0] count,
    output logic [1:0] state,
    output logic tick_1s,
    output logic scan_toggle
);

    // Sinyal internal
    logic enable;
    logic load;

    // Modul 1: Clock Enable
    clock_enable #(
        .CLK_HZ(CLK_HZ),
        .SCAN_TOGGLE_HZ(SCAN_TOGGLE_HZ)
    ) u_clock (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .load(load),
        .tick_1s(tick_1s),
        .scan_toggle(scan_toggle)
    );

    // Modul 2: FSM Controller
    fsm_controller u_fsm (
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

    // Modul 3: Countdown Counter
    countdown_counter u_counter (
        .clk(clk),
        .reset(reset),
        .load(load),
        .enable(enable),
        .tick_1s(tick_1s),
        .count(count)
    );

endmodule

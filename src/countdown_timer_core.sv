`timescale 1ns/1ps

module countdown_timer_core #(
    parameter integer CLK_HZ = 10_000_000,
    parameter integer SCAN_TOGGLE_HZ = 2_000,
    parameter integer DEBOUNCE_CYCLES = 100_000
)(
    input logic clk,
    input logic reset,
    input logic start,
    input logic pause,
    input logic resume,

    output logic [6:0] seg,
    output logic [1:0] digit_select
);

    // Sinyal internal reset
    logic reset_ff1;
    logic reset_sync;

    // Sinyal tombol
    logic start_pulse;
    logic pause_pulse;
    logic resume_pulse;
    logic unused_start_level;
    logic unused_pause_level;
    logic unused_resume_level;

    // Sinyal timer
    logic [5:0] count;
    logic [1:0] state;
    logic tick_1s;
    logic scan_toggle;

    // Sinyal BCD
    logic [3:0] tens;
    logic [3:0] ones;
    logic [3:0] selected_bcd;

    // =====================================
    // 1. RESET SYNCHRONIZER
    // =====================================

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            reset_ff1  <= 1'b1;
            reset_sync <= 1'b1;
        end
        else begin
            reset_ff1  <= 1'b0;
            reset_sync <= reset_ff1;
        end
    end

    // =====================================
    // 2. BUTTON START
    // =====================================

    button_conditioner #(
        .DEBOUNCE_CYCLES(DEBOUNCE_CYCLES)
    ) u_start (
        .clk(clk),
        .reset(reset_sync),
        .button_in(start),
        .button_level(unused_start_level),
        .button_pulse(start_pulse)
    );

    // =====================================
    // 3. BUTTON PAUSE
    // =====================================

    button_conditioner #(
        .DEBOUNCE_CYCLES(DEBOUNCE_CYCLES)
    ) u_pause (
        .clk(clk),
        .reset(reset_sync),
        .button_in(pause),
        .button_level(unused_pause_level),
        .button_pulse(pause_pulse)
    );

    // =====================================
    // 4. BUTTON RESUME
    // =====================================

    button_conditioner #(
        .DEBOUNCE_CYCLES(DEBOUNCE_CYCLES)
    ) u_resume (
        .clk(clk),
        .reset(reset_sync),
        .button_in(resume),
        .button_level(unused_resume_level),
        .button_pulse(resume_pulse)
    );

    // =====================================
    // 5. TIMER CORE
    // =====================================

    timer_core #(
        .CLK_HZ(CLK_HZ),
        .SCAN_TOGGLE_HZ(SCAN_TOGGLE_HZ)
    ) u_timer (
        .clk(clk),
        .reset(reset_sync),
        .start(start_pulse),
        .pause(pause_pulse),
        .resume(resume_pulse),
        .count(count),
        .state(state),
        .tick_1s(tick_1s),
        .scan_toggle(scan_toggle)
    );

    // =====================================
    // 6. BINARY TO BCD
    // =====================================

    binary_to_bcd u_bcd (
        .binary(count),
        .tens(tens),
        .ones(ones)
    );

    // =====================================
    // 7. DISPLAY SCANNER
    // =====================================

    display_scanner u_scanner (
        .scan_toggle(scan_toggle),
        .tens(tens),
        .ones(ones),
        .selected_bcd(selected_bcd),
        .digit_select(digit_select)
    );

    // =====================================
    // 8. SEVEN SEGMENT DECODER
    // =====================================

    seven_segment_decoder u_decoder (
        .bcd(selected_bcd),
        .seg(seg)
    );
    // Sinyal observasi untuk simulasi dan debugging
logic unused_debug;

assign unused_debug = &{1'b0, state, tick_1s};

endmodule

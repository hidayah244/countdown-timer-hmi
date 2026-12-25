`timescale 1ns/1ps

module clock_enable #(
    parameter integer CLK_HZ = 10_000_000,
    parameter integer SCAN_TOGGLE_HZ = 2_000
)(
    input  logic clk,
    input  logic reset,
    input  logic enable,
    input  logic load,

    output logic tick_1s,
    output logic scan_toggle
);

    localparam integer SEC_WIDTH =
        (CLK_HZ > 1) ? $clog2(CLK_HZ) : 1;

    localparam integer SCAN_DIV =
        CLK_HZ / SCAN_TOGGLE_HZ;

    localparam integer SCAN_WIDTH =
        (SCAN_DIV > 1) ? $clog2(SCAN_DIV) : 1;

    // Konstanta dengan lebar bit yang sesuai
    localparam logic [SEC_WIDTH-1:0] SEC_MAX =
        SEC_WIDTH'(CLK_HZ - 1);

    localparam logic [SCAN_WIDTH-1:0] SCAN_MAX =
        SCAN_WIDTH'(SCAN_DIV - 1);

    logic [SEC_WIDTH-1:0] sec_count;
    logic [SCAN_WIDTH-1:0] scan_count;

    // Pulsa satu detik
    assign tick_1s = enable && !reset && !load &&
                     (sec_count == SEC_MAX);

    // Counter waktu countdown
    always_ff @(posedge clk) begin
        if (reset || load)
            sec_count <= '0;

        else if (enable) begin
            if (sec_count == SEC_MAX)
                sec_count <= '0;
            else
                sec_count <= sec_count + 1'b1;
        end
    end

    // Counter refresh display
    always_ff @(posedge clk) begin
        if (reset) begin
            scan_count  <= '0;
            scan_toggle <= 1'b0;
        end

        else begin
            if (scan_count == SCAN_MAX) begin
                scan_count  <= '0;
                scan_toggle <= ~scan_toggle;
            end

            else begin
                scan_count <= scan_count + 1'b1;
            end
        end
    end

endmodule


`timescale 1ns/1ps

module countdown_counter #(
    parameter logic [5:0] INITIAL_VALUE = 6'd60
)(
    input  logic clk,
    input  logic reset,
    input  logic load,
    input  logic enable,
    input  logic tick_1s,

    output logic [5:0] count
);

    always_ff @(posedge clk) begin
        if (reset) begin
            count <= INITIAL_VALUE;
        end
        else if (load) begin
            count <= INITIAL_VALUE;
        end
        else if (enable && tick_1s && count > 0) begin
            count <= count - 1'b1;
        end
    end

endmodule

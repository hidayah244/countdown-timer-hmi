`timescale 1ns/1ps

module binary_to_bcd (
    input  logic [5:0] binary,

    output logic [3:0] tens,
    output logic [3:0] ones
);

    always_comb begin

        if (binary >= 6'd60) begin
            tens = 4'd6;
            ones = 4'(binary - 6'd60);
        end

        else if (binary >= 6'd50) begin
            tens = 4'd5;
            ones = 4'(binary - 6'd50);
        end

        else if (binary >= 6'd40) begin
            tens = 4'd4;
            ones = 4'(binary - 6'd40);
        end

        else if (binary >= 6'd30) begin
            tens = 4'd3;
            ones = 4'(binary - 6'd30);
        end

        else if (binary >= 6'd20) begin
            tens = 4'd2;
            ones = 4'(binary - 6'd20);
        end

        else if (binary >= 6'd10) begin
            tens = 4'd1;
            ones = 4'(binary - 6'd10);
        end

        else begin
            tens = 4'd0;
            ones = binary[3:0];
        end

    end

endmodule

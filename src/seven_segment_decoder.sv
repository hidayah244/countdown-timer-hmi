`timescale 1ns/1ps

module seven_segment_decoder (
    input  logic [3:0] bcd,
    output logic [6:0] seg
);

    // Urutan bit: a b c d e f g
    // Active high: 1 = ON, 0 = OFF

    always_comb begin

        case (bcd)

            4'd0: seg = 7'b1111110;
            4'd1: seg = 7'b0110000;
            4'd2: seg = 7'b1101101;
            4'd3: seg = 7'b1111001;
            4'd4: seg = 7'b0110011;
            4'd5: seg = 7'b1011011;
            4'd6: seg = 7'b1011111;
            4'd7: seg = 7'b1110000;
            4'd8: seg = 7'b1111111;
            4'd9: seg = 7'b1111011;

            // Input tidak valid
            default: seg = 7'b0000000;

        endcase

    end

endmodule

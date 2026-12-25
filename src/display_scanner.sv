`timescale 1ns/1ps

module display_scanner (
    input  logic scan_toggle,
    input  logic [3:0] tens,
    input  logic [3:0] ones,

    output logic [3:0] selected_bcd,
    output logic [1:0] digit_select
);

    always_comb begin

        if (scan_toggle == 1'b0) begin

            // Mengaktifkan digit puluhan
            selected_bcd = tens;
            digit_select = 2'b10;

        end

        else begin

            // Mengaktifkan digit satuan
            selected_bcd = ones;
            digit_select = 2'b01;

        end

    end

endmodule

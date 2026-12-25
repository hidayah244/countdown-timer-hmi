`timescale 1ns/1ps

module button_conditioner #(
    parameter integer DEBOUNCE_CYCLES = 100_000
)(
    input  logic clk,
    input  logic reset,
    input  logic button_in,

    output logic button_level,
    output logic button_pulse
);

    localparam integer COUNTER_WIDTH =
        (DEBOUNCE_CYCLES > 1) ?
        $clog2(DEBOUNCE_CYCLES) : 1;

    logic sync_ff1;
    logic sync_ff2;

    logic [COUNTER_WIDTH-1:0] debounce_count;
    localparam logic [COUNTER_WIDTH-1:0] DEBOUNCE_MAX =
    COUNTER_WIDTH'(DEBOUNCE_CYCLES - 1);

    // Synchronizer dua flip-flop
    always_ff @(posedge clk) begin
        if (reset) begin
            sync_ff1 <= 1'b0;
            sync_ff2 <= 1'b0;
        end

        else begin
            sync_ff1 <= button_in;
            sync_ff2 <= sync_ff1;
        end
    end

    // Debouncer dan rising edge detector
    always_ff @(posedge clk) begin
        if (reset) begin
            debounce_count <= '0;
            button_level   <= 1'b0;
            button_pulse   <= 1'b0;
        end

        else begin

            // Default pulsa tidak aktif
            button_pulse <= 1'b0;

            // Input sama dengan kondisi stabil
            if (sync_ff2 == button_level) begin
                debounce_count <= '0;
            end

            // Input baru sudah stabil
            else if (debounce_count == DEBOUNCE_MAX) begin

                button_level   <= sync_ff2;
                debounce_count <= '0;

                // Pulsa hanya ketika tombol ditekan
                if (sync_ff2 == 1'b1)
                    button_pulse <= 1'b1;

            end

            // Menghitung durasi kestabilan input
            else begin
                debounce_count <= debounce_count + 1'b1;
            end

        end
    end

endmodule

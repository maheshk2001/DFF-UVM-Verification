// Code your design here
`timescale 1ns/1ps

module dff(
    input logic clk,
    input logic reset,
    input logic in,
    output logic out
);

    always_ff @(posedge clk) begin
        if (reset) begin
            out <= 1'b0;
        end else begin
            out <= in;
        end
    end

endmodule

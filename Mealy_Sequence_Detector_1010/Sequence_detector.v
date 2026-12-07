`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 20:44:04
// Design Name: 
// Module Name: Sequence_detector
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Sequence_detector(
    input clk,
    input rst,
    input x,
    output reg y
);

    reg [1:0] ns, ps;

    parameter S0 = 2'b00,
              S1 = 2'b01,
              S2 = 2'b10,
              S3 = 2'b11;

    // State Register
    always @(posedge clk) begin
        if (rst)
            ps <= S0;
        else
            ps <= ns;
    end

    // Next State and Output Logic
    always @(*) begin
        ns = ps;
        y = 1'b0;

        case (ps)

            S0: begin
                if (x == 1'b1)
                    ns = S1;
                else
                    ns = S0;
            end

            S1: begin
                if (x == 1'b0)
                    ns = S2;
                else
                    ns = S1;
            end

            S2: begin
                if (x == 1'b1)
                    ns = S3;
                else
                    ns = S0;
            end

            S3: begin
                if (x == 1'b0) begin
                    ns = S2;
                    y = 1'b1;
                end
                else
                    ns = S1;
            end

            default: begin
                ns = S0;
                y = 1'b0;
            end

        endcase
    end

endmodule
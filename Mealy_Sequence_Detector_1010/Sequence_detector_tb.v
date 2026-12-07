`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 20:44:53
// Design Name: 
// Module Name: Sequence_detector_tb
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



`timescale 1ns / 1ps

module Sequence_detector_tb;

    reg clk;
    reg rst;
    reg x;

    wire y;
  
    Sequence_detector uut (
        .clk(clk),
        .rst(rst),
        .x(x),
        .y(y)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst = 1;
        x = 0;

        // Apply reset
        #10;
        rst = 0;

        // Input sequence: 101010
        @(negedge clk); x = 1;
        @(negedge clk); x = 0;
        @(negedge clk); x = 1;
        @(negedge clk); x = 0;
        @(negedge clk); x = 1;
        @(negedge clk); x = 0;

        // Additional test
        @(negedge clk); x = 0;
        @(negedge clk); x = 0;
        @(negedge clk); x = 1;
        @(negedge clk); x = 1;
        @(negedge clk); x = 0;

        #20;
        $finish;

    end

   
endmodule

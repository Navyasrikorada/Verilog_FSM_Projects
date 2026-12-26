`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 17:54:28
// Design Name: 
// Module Name: Vending_Machine_tb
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


module Vending_Machine_tb;
    reg clk;
    reg rst;
    reg [1:0] coin;
    wire dispense;
    wire [3:0] change;
Vending_Machine DUT (
        .clk(clk),
        .rst(rst),
        .coin(coin),
        .dispense(dispense),
        .change(change)
    );
    always #5 clk = ~clk;
    initial
    begin
        clk = 0;
        rst = 1;
        coin = 2'b00;

        #10;
        rst = 0;

        // Test 1: Insert Rs.5 + Rs.5 + Rs.5
        coin = 2'b01;
        #10;
        coin = 2'b01;
        #10;
        coin = 2'b01;
        #10;

        // Test 2: Insert Rs.5 + Rs.10
        coin = 2'b01;
        #10;
        coin = 2'b10;
        #10;

        // Test 3: Insert Rs.10 + Rs.10
        coin = 2'b10;
        #10;
        coin = 2'b10;
        #10;

        // Test 4: Insert Rs.5 and cancel
        coin = 2'b01;
        #10;
        coin = 2'b00;
        #10;

        // Test 5: Insert Rs.10 and cancel
        coin = 2'b10;
        #10;
        coin = 2'b00;
        #10;

        $finish;
    end
endmodule



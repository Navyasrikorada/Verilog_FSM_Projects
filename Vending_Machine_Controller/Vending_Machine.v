`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 17:53:45
// Design Name: 
// Module Name: Vending_Machine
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


module Vending_Machine(
  input clk,
  input rst,
  input [1:0] coin,
  output reg dispense,
  output  reg [3:0] change
 );
parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
reg [1:0] ns, ps;
always@(posedge clk or negedge rst)
begin 
if(rst) 
    ps <= S0;
else
    ps <= ns;
end
always@(*)
begin 
   ns = ps;
   dispense = 0;
   change = 0;
case(ps)
   S0: begin
     case (coin)
       2'b00: ns = S0;
       2'b01: ns = S1;
       2'b10: ns = S2;
       default: ns = S0;
     endcase
   end
   
   S1: begin
     case (coin)
       2'b00: begin
         ns = S0;
         change = 5;
       end
       2'b01: begin
          ns = S2;
       end
       2'b10: begin
          ns = S0;
          dispense = 1;
       end
       default: ns = S1;
      endcase
    end
    
    S2: begin
      case (coin)
        2'b00: begin
          ns = S0;
          change = 10;
        end
        2'b01: begin
          ns = S0;
          dispense = 1;
        end
        2'b10: begin
          ns = S0;
          dispense = 1;
          change = 5;
        end
        default: ns = S2;
      endcase
     end
     default: begin
       ns = S0;
       dispense = 0;
       change = 0;
     end
    endcase 
  end  
endmodule

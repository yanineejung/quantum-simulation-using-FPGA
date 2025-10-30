`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/15/2021 12:59:27 PM
// Design Name: 
// Module Name: testCX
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


module testCX();
CX cx(o, clock);
reg clock;
wire [4*16-1:0] o;
initial
begin
clock=0;
end
always #10 clock=~clock;
endmodule

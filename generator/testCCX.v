`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/24/2021 03:04:05 PM
// Design Name: 
// Module Name: testCCX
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


module testCCX();
CCX ccx(res, clock);
wire [4*64-1:0] res;
reg clock;

initial clock=0;

always #5 clock=~clock;
endmodule

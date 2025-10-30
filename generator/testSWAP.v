`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/25/2021 02:41:21 PM
// Design Name: 
// Module Name: testSWAP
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


module testSWAP();
SWAP swap(res, clock);
wire [4*64-1:0] res;
reg clock;

initial clock=0;
always #5 clock=~clock;

endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2021 10:38:39 PM
// Design Name: 
// Module Name: testVectorGenerator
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


module testVectorGenerator();

parameter N_QUBIT=3;
parameter FP=32;
localparam WIDTH=2**N_QUBIT;

reg clk=0;
wire [FP*WIDTH-1:0] res;

VEC_GEN #(.N_QUBIT(N_QUBIT), .FP(FP)) vg(.res(res), .clock(clk));

always #10 clk=~clk;
endmodule
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2021 11:34:27 PM
// Design Name: 
// Module Name: test2Q1Ctype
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


module test2Q1Ctype();
CR #(.C(1), .T(0), .DEG(60), .N_QUBIT(N_QUBIT)) cr (.res(oCR), .clock(clk));

reg clk;
wire [FP*SIZE-1:0] oCR;

parameter N_QUBIT=2;
parameter FP=32;
localparam SIZE=(2**N_QUBIT)*(2**N_QUBIT);

initial
begin
clk=0;
end
always #10 clk=~clk;
endmodule

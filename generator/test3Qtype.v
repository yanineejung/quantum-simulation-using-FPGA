`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/15/2021 04:12:37 PM
// Design Name: 
// Module Name: test3Q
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


module test3Q();
CCX #(.C1(1), .C2(2), .T(0), .N_QUBIT(N_QUBIT)) ccx (.res(oCCX), .clock(clk));

reg clk;
wire [FP*SIZE-1:0] oCCX;

parameter N_QUBIT=3;
parameter FP=32;
localparam SIZE=(2**N_QUBIT)*(2**N_QUBIT);

initial
begin
clk=0;
end
always #10 clk=~clk;

endmodule

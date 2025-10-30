`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2021 12:13:20 AM
// Design Name: 
// Module Name: test1Q1Ctype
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


module test2Qtype();
CX #(.C(1),.T(0), .N_QUBIT(N_QUBIT)) cx (.res(oCX), .clock(clk));
CY #(.C(1),.T(0), .N_QUBIT(N_QUBIT)) cy (.res(oCY), .clock(clk));
CZ #(.C(1),.T(0), .N_QUBIT(N_QUBIT)) cz (.res(oCZ), .clock(clk));

reg clk;
wire [FP*SIZE-1:0] oCX, oCY, oCZ;

parameter N_QUBIT=3;
parameter FP=32;
localparam SIZE=(2**N_QUBIT)*(2**N_QUBIT);

initial
begin
clk=0;
end
always #10 clk=~clk;
endmodule

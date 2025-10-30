`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2021 09:08:03 PM
// Design Name: 
// Module Name: test1Qtype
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


module test1Qtype();
X #(.T(0), .N_QUBIT(N_QUBIT)) x (.res(oX), .clock(clk));
Y #(.T(0), .N_QUBIT(N_QUBIT)) y (.res(oY), .clock(clk));
Z #(.T(0), .N_QUBIT(N_QUBIT)) z (.res(oZ), .clock(clk));
H #(.T(0), .N_QUBIT(N_QUBIT)) h (.res(oH), .clock(clk));
S #(.T(0), .N_QUBIT(N_QUBIT)) s (.res(oS), .clock(clk));
T #(.T(0), .N_QUBIT(N_QUBIT)) t (.res(oT), .clock(clk));

reg clk;
wire [FP*SIZE-1:0] oX, oY, oZ, oH, oS, oT;

parameter N_QUBIT=2;
parameter FP=32;
localparam SIZE=(2**N_QUBIT)*(2**N_QUBIT);

initial
begin
clk=0;
end
always #10 clk=~clk;
endmodule

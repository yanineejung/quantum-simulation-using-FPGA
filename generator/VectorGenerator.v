`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2021 10:37:29 PM
// Design Name: 
// Module Name: VectorGenerator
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


module VEC_GEN(res, clock);
output reg [FP*WIDTH-1:0] res;
input clock;

parameter N_QUBIT=3;
parameter FP=32;
localparam WIDTH=2**N_QUBIT;

integer row;
always @(posedge clock)
begin
    for(row=0; row<WIDTH; row=row+1)
    begin
        if(row==0)
            res[FP*row +:FP]=32'b0_1_00000000000000_0_0_00000000000000;
        else
            res[FP*row +:FP]=32'b0;
    end
end

endmodule


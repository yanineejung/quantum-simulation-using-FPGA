`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/27/2021 11:09:05 AM
// Design Name: 
// Module Name: ALU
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

module ALU(S, z, Cout, A, B, Cin, alu_ops);
output reg [31:0] S;
output z;
output reg Cout;
input [31:0] A;
input [31:0] B;
input Cin;
input [2:0] alu_ops;

assign z=~|S; //~| 4'b0000 is 1'b1

always@(A or B or alu_ops)
begin
    case(alu_ops)
        3'b001: {Cout,S}=A-B;
        3'b010: S=A&B;
        3'b011: S=A|B;
        3'b100: S=A^B;
        3'b101: S=(A==B)?1'b1:1'b0;
        3'b101: S=~A;
        default: {Cout,S}=A+B+Cin;
    endcase
end



endmodule

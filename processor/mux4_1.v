`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/01/2021 03:31:18 PM
// Design Name: 
// Module Name: mux4_1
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



module mux4_1(out, in0, in1, in2, in3, sel);
parameter WIDTH=32;
output [WIDTH-1:0] out;
input [WIDTH-1:0] in0;
input [WIDTH-1:0] in1;
input [WIDTH-1:0] in2;
input [WIDTH-1:0] in3;
input [1:0] sel;

reg [WIDTH-1:0] new_out;

assign out=new_out;

always @(sel)
begin
    case(sel)
        2'b00: new_out=in0;
        2'b01: new_out=in1;
        2'b10: new_out=in2;
        2'b11: new_out=in3; 
    endcase
end

endmodule


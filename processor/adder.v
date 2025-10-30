`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/26/2021 09:38:14 PM
// Design Name: 
// Module Name: adder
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


module adder(s, cout, A, B, Cin);
    parameter WIDTH = 31;   
    output [WIDTH-1:0] s;
    output cout;
    input [WIDTH-1:0] A;
    input [WIDTH-1:0] B;
    input Cin;
    
assign {cout, s} = A+B+Cin;
     
endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/31/2021 02:11:23 PM
// Design Name: 
// Module Name: multiplier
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

// find the product of multiply complex number
module multiplier(
output [4*FP-1:0] product,
output temp_re1,
output temp_re2,
output temp_im1,
output temp_im2,
input [2*FP-1:0]c1,
input [2*FP-1:0]c2
    );
parameter FP = 16;
localparam Q = FP-2;
reg signed [FP-1:0] Re1, Re2, Im1, Im2;
reg signed [2*FP-1:0] Re, Im;
reg signed [4*FP-1:0] temp_re1, temp_re2, temp_im1, temp_im2;

always @(c1, c2, product)
fork
   Re1 = c1[2*FP-1:FP];
   Im1 = c1[FP-1:0];
   Re2 = c2[2*FP-1:FP];
   Im2 = c2[FP-1:0];
join

always @(Re1, Im1, Re2, Im2)
fork
   temp_re1 = Re1*Re2;  //Re1*Re2
   temp_re2 = -(Im1*Im2);    //Im1*Im2
   temp_im1 = Re1*Im2; //Re1*Im2
   temp_im2 = Re2*Im1; //Re2*Im1
join

always @(Re1, Im1, Re2, Im2)
fork
   Re = temp_re1+temp_re2;
   Im = temp_im1+temp_im2;
join

assign product = {Re, Im};


//always @(c1, c2, product)
//fork
//   temp_re1 = c1[2*FP-3:FP]*c2[2*FP-3:FP];  //Re1*Re2
//   temp_re2 = c1[FP-3:0]*c2[FP-3:0];    //Im1*Im2
//   temp_im1 = c1[2*FP-3:FP]*c2[FP-3:0]; //Re1*Im2
//   temp_im2 = c1[FP-3:0]*c2[2*FP-3:FP]; //Re2*Im1
//join


endmodule






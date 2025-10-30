`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/22/2021 11:18:14 PM
// Design Name: 
// Module Name: test_multiplier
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


module test_multiplier();
multiplier #(.FP(FP)) m(product,temp_re1, temp_re2, temp_im1, temp_im2, c1,c2);

//parameter FP = 16;
parameter FP = 4;


wire [4*FP-1:0] product;
wire [4*FP-1:0] temp_re1, temp_re2, temp_im1, temp_im2;
reg [2*FP-1:0] c1, c2;

initial 
begin
//c1 = 32'b0100_0000_0000_0000_0000_0100_0001_1010;
//c2 = 32'b1000_0101_1011_1111_1001_0000_0000_0010;
c1 = 8'b0100_1010;
c2 = 8'b1000_1111;
end
endmodule

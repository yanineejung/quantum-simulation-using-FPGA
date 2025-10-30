`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/22/2021 11:04:13 PM
// Design Name: 
// Module Name: shiftRegister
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


module shiftRegister(out, d, en, clk);

parameter MSB=8; // to signify width of shift register

output reg [MSB-1:0] out;
input [MSB-1:0] d;
input en; // to enable shift = 1 -> shift
input clk;

always @ (posedge clk)
begin
    if(en)
    begin
        out<={d, out[MSB-1:1]};
    end
end

endmodule

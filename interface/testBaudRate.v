`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/27/2021 11:44:44 AM
// Design Name: 
// Module Name: testBaudRate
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


module testBaudRate();
UART_baudrateGenerator I_BAUDGEN(
    	.clk(Clk)               ,
    	.Rst_n(Rst_n)           ,
    	.tick(tick)             ,
    	.BaudRate(BaudRate)
    );

reg Clk;
reg Rst_n;
wire [15:0] BaudRate;
assign BaudRate=16'd325;

initial
begin
Clk=0;
Rst_n=1;
#100
Rst_n=~Rst_n;
#100
Rst_n=~Rst_n;
//#500
//Rst_n=~Rst_n;
end
always#1 Clk=~Clk;
endmodule

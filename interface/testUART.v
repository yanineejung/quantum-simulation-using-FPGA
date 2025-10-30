`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/26/2021 11:43:28 PM
// Design Name: 
// Module Name: testUART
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


module testUART();

//topUART tu(.Clk(clk),.Rst_n(Rst_n),.Rx(Rx),.Tx(Tx),.RxData(RxData),.RxDone(RxDone),.TxDone(TxDone),.tick(tick));
UART_rx I_RS232RX(
    	.clk(clk)             	,
   	.rst_n(Rst_n)         	,
    	.RxEn(RxEn)           	,
    	.RxData(RxData)       	,
    	.RxDone(RxDone)       	,
    	.Rx(Rx)               	,
    	.tick(tick)           	,
    	.nbits(NBits)           ,
    	.read_enable(read_enable),
    	.counter(counter)
    );

//Make connections between Tx module and TOP inputs and outputs and the other modules
UART_tx I_RS232TX(
   	.clk(clk)            	,
    .rst_n(Rst_n)         	,
    .TxEn(TxEn)           	,
    .TxData(TxData)      	,
   	.TxDone(TxDone)      	,
   	.Tx(Tx)               	,
   	.tick(tick)           	,
   	.nbits(NBits)
    );
 
UART_baudrateGenerator I_BAUDGEN(
    	.clk(clk)               ,
    	.Rst_n(Rst_n)           ,
    	.tick(tick)             ,
    	.BaudRate(BaudRate)
    );
    
wire [3:0] NBits, counter;
wire [15:0] BaudRate;
reg clk; // Clock
reg Rst_n, Rx, RxEn; // Reset
//wire Tx; // RS232 TX line.
wire [7:0] RxData; // Received data

wire [7:0] TxData;    

//assign BaudRate=16'd325;
//assign BaudRate=16'd27;
assign BaudRate=16'd2;
assign TxData = (RxDone)?RxData:8'b0;
assign TxEn = (RxDone)?1'b1:1'b0;
assign NBits=4'b1000;



initial
begin
RxEn=1;
clk=0;
Rst_n=1;
#640
Rx=1;
#5
Rx=0;
#20
Rx=1;
#10
Rx=0;
#5
Rx=1;
#20
Rx=0;
#5
Rx=1;
#5
Rx=0;
#5
Rx=0;
#5
Rx=1;
#10
Rx=0;
#5
Rx=1;
#20
Rx=0;
#5
Rx=1;
#5
Rx=0;
#5
Rx=0;
#5
Rx=1;
#10
Rx=0;
#5
RxEn=0;
Rx=1;
#20
Rx=0;
#5
Rx=1;
#5
Rx=0;
#20
Rx=1;
#5
Rx=0;
#20
Rx=1;
#450
RxEn=1;
Rx=0;
#10
Rst_n=0;
end

always #1 clk=~clk;

endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/15/2021 05:19:04 PM
// Design Name: 
// Module Name: TestUARTCollectData
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: decribes conection between UART_Rx and collectdata
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module TestUARTCollectData();
// Architecture part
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

collectData cd(
    .addr(addr)             ,
    .data(data)             ,
    .ps(ps)                 ,
    .wr(wr)                 ,
    .tc_cs(tc_cs)           ,
    .check_sum(check_sum)   ,
    .inp(inp)               ,
    .clk(clk)
    );

assign NBits=4'b1000;
assign BaudRate=16'd2;
//assign TxData = (RxDone)?RxData:8'b0;
assign TxEn = (RxDone)?1'b1:1'b0;


// Identifier of system
wire [15:0] BaudRate;
reg clk; // Clock
reg Rst_n; // Reset
reg [4:0] cnt_tick;
// Identifier of Tx part
reg [7:0] TxData;    
wire [3:0] NBits, counter;

// Identifier of Rx part
reg Rx; // RS232 RX line.
reg RxEn;
wire [7:0] RxData; // Received data
reg [3:0] cnt_rx;

// Identifier of collectData part
localparam DATA_WIDTH=8;
wire [15:0] addr;
wire [DATA_WIDTH*16-1:0] data;
wire [2:0] ps; //state machine
wire [7:0] tc_cs, check_sum;
reg [175:0] rec; 
reg [7:0] inp;
reg [5:0] count=0;

initial
begin
//rec=176'b00111010000100000000000100000000000000000010000101000110000000010011011000000001001000010100011100000001001101100000000001111110111111100000100111010010000110010000000101010001;
rec=8'b11010100;
cnt_tick=0;
cnt_rx=0;
TxData=0;
RxEn=1;
clk=0;
Rst_n=1;
end

// assign clk
always #1 clk=~clk;

// assign data to Rx
always @(posedge tick)
begin
    if(cnt_tick==5'b10000)
    begin
        if(count<8) 
        begin
            Rx=rec[count];
            count=count+1; 
            cnt_rx=cnt_rx+1;
        end
        else
        begin
            count<=0; 
        end
        cnt_tick<=0;
    end
    else
    begin
        cnt_tick<=cnt_tick+1;
    end
        
end

//// assign RxData to TxData for sending to collectData module
//always @(Rx)
//begin
//    TxData<=RxData;
////    TxData<={Rx,TxData[7:1]};
//end


always @(RxDone)
begin
    if(RxDone)
    begin
        inp<=RxData;
    end
end

//// send Tx to inp
//always @ (cnt_rx)
//begin
//    if(cnt_rx==DATA_WIDTH-1) 
//    begin
//        inp<=TxData;
//    end 
//end
endmodule

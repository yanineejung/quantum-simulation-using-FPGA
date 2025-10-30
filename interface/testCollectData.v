`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/22/2021 10:48:23 PM
// Design Name: 
// Module Name: testCollectData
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


module testCollectData();
collectData cd(addr, data, ps, wr, tc_cs, check_sum, inp,clk);
wire [15:0] addr; // for collcting address from record
wire [DATA_WIDTH*16-1:0] data;
wire [2:0] ps;
wire [7:0] tc_cs, check_sum;
reg [175:0] rec;
reg [7:0] inp;
reg clk; // clk of serial module
reg clk_module; // clk of collectData module must be slower than clk DATA_WIDTH times
reg [5:0] count;

localparam DATA_WIDTH=8;
initial
begin
clk=0;
clk_module=0;
inp=0;
count=0;
// data for each record is length 22 bytes
//rec=44'h3A10010000214601360121470136007EFE09D2190140; // it break when data hex more than 12 digits
// 3A -> : (start)
// 10 -> byte count is maximum byte count in each data field
// 0100 -> address 
// 00 -> rec type (00 = data, 01 = end of file)
// 214601360121470136007EFE09D21901 -> data
// 51 -> checksum
rec=176'b00111010000100000000000100000000000000000010000101000110000000010011011000000001001000010100011100000001001101100000000001111110111111100000100111010010000110010000000101010001;
#225
// data for each record is length 22 bytes
//rec=44'h3A100110002146017E17C20001FF5F16002148011928; // it break when data hex more than 12 digits
// 3A -> : (start)
// 10 -> byte count is maximum byte count in each data field
// 0110 -> address 
// 00 -> rec type (00 = data, 01 = end of file)
// 2146017E17C20001FF5F160021480119 -> data
// 28 -> checksum
rec=176'b00111010000100000000000100010000000000000010000101000110000000010111111000010111110000100000000000000001111111110101111100010110000000000010000101001000000000010001100100101000;
#225
// data for each record is length 22 bytes
//rec=44'h3A10012000194E79234623965778239EDA3F01B2CAA7; // it break when data hex more than 12 digits
// 3A -> : (start)
// 10 -> byte count is maximum byte count in each data field
// 0120 -> address 
// 00 -> rec type (00 = data, 01 = end of file)
// 194E79234623965778239EDA3F01B2CA -> data
// A7 -> checksum
rec=176'b00111010000100000000000100100000000000000001100101001110011110010010001101000110001000111001011001010111011110000010001110011110110110100011111100000001101100101100101010100111;
end

always
begin
    #5
    clk<=~clk;
end

always @ (posedge clk)
begin
    if(count<22) 
    begin
        inp<=rec[DATA_WIDTH*(21-count) +:DATA_WIDTH];
//        inp<=rec[47 -:DATA_WIDTH];
        count<=count+1;
    end 
    else
    begin
        count=0;
    end
end
endmodule

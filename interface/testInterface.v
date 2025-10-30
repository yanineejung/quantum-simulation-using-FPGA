`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/08/2021 11:16:20 AM
// Design Name: 
// Module Name: testInterface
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


module testInterface();

extractingRecord #(.length(length)) tExRec (.addr(addr), .type(type), .data(data), .check_sum(check_sum), .c_flag(c_flag), .rec(rec), .clk(clk));
writingDataToMem #(.data_width(data_width), .addr_width(addr_width)) wdm (.mem(mem), .w_flag(w_flag), .addr(addr), .data(data), .c_flag(c_flag), .clk(clk));

parameter length = 344;
parameter data_width = 256;
parameter addr_width = 16;

localparam data_length = length - 89;
reg [length-1:0] rec;
//wire [15:0] byte_count;
wire [addr_width-1:0] addr;
wire [15:0] type;
wire [data_length:0] data;
wire [15:0] check_sum;
wire c_flag;
wire [data_width*addr_width-1:0] mem;

//wire [7:0] start_code;
reg clk=0;

initial
begin
clk=0;
//rec = :10010000214601360121470136007EFE09D2190140
rec = 344'b00111010_00110001_00110000_00110000_00110001_00110000_00110000_00110000_00110000_00110010_00110001_00110100_00110110_00110000_00110001_00110011_00110110_00110000_00110001_00110010_00110001_00110100_00110111_00110000_00110001_00110011_00110110_00110000_00110000_00110111_01000101_01000110_01000101_00110000_00111001_01000100_00110010_00110001_00111001_00110000_00110001_00110100_00110000;

end
assign addr=4'b1111;

always #10 clk=~clk;

endmodule

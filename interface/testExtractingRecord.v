`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/06/2021 09:56:36 PM
// Design Name: 
// Module Name: testExtractingRecord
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


module testExtractingRecord();
extractingRecord #(.length(length)) tExRec (.addr(addr), .type(type), .data(data), .check_sum(check_sum), .c_flag(c_flag), .rec(rec), .clk(clk));

parameter length = 344;
localparam data_length = length - 89;
reg [length-1:0] rec;
//wire [15:0] byte_count;
wire [31:0] addr;
wire [15:0] type;
wire [data_length:0] data;
wire [15:0] check_sum;
wire c_flag;
//wire [7:0] start_code;
reg clk=0;

initial
begin
clk=0;
//rec = :10010000214601360121470136007EFE09D2190140
rec = 344'b00111010_00110001_00110000_00110000_00110001_00110000_00110000_00110000_00110000_00110010_00110001_00110100_00110110_00110000_00110001_00110011_00110110_00110000_00110001_00110010_00110001_00110100_00110111_00110000_00110001_00110011_00110110_00110000_00110000_00110111_01000101_01000110_01000101_00110000_00111001_01000100_00110010_00110001_00111001_00110000_00110001_00110100_00110000;
end

always #10 clk=~clk;

endmodule

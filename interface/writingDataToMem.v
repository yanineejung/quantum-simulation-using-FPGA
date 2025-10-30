`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/07/2021 01:19:56 AM
// Design Name: Yaninee Jungjarassub
// Module Name: extractingRecord
// Project Name: Thesis
// Target Devices: 
// Tool Versions: 
// Description: This module use for writing data which is extracted from Record to memory
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module writingDataToMem(
//output mem,
output c_flag,
input addr,
input data,
input wr,
input clk);

parameter data_width = 256;
parameter addr_width = 256;
reg [data_width-1:0] mem [0:1<<addr_width-1];
//reg [7:0] cnt; //for counting addr

reg c_flag=0;
wire [addr_width-1:0] addr;
wire [data_width-1:0] data;
reg [data_width-1:0] data_out;
//reg [data_width*addr_width-1:0] mem;

//Tri-state buffer
assign data=(wr==0)?data_out:256'bZ;

initial
begin
    $readmemb("data.list", mem);
end

// Reading memory
always @(addr)
begin
	$display("%10d - mem[%h] -  %h\n",$time, addr,data_out);	
    data_out=mem[addr];
end

// writing memory
always @(posedge clk)
begin: MEM_WRITE
    c_flag=0;
    if(wr) //rec is already extracted
    begin
//        mem[data_width*addr +:data_width]=data;
        mem[addr]<=data;
        c_flag<=1; //rec is already written
        $display("%10d - mem[%h] - %h\n", $time, addr, data);
    end
end
//assign mem=m_temp;
endmodule

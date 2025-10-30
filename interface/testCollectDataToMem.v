`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/16/2021 11:15:59 PM
// Design Name: 
// Module Name: testCollectDataToMem
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: describe writng data from CollectData module to Memory
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module testCollectDataToMem();

writingDataToMem #(.data_width(data_width), .addr_width(addr_width)) wdm (
    .c_flag(c_flag), 
    .addr(addr), 
    .data(data), 
    .wr(wr), 
    .clk(clk));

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
    
// identifier of wdm 
parameter data_width = 128;
parameter addr_width = 16;
//reg [addr_width-1:0] addr;
wire [data_width-1:0] data;
reg clk;

// Identifier of collectData part
localparam DATA_WIDTH=8;
wire [addr_width-1:0] addr;
wire [DATA_WIDTH*16-1:0] data;
wire [2:0] ps; //state machine
wire [7:0] tc_cs, check_sum;
reg [175:0] rec; 
reg [7:0] inp;
reg [5:0] count;

// Instant identifier
reg [data_width-1:0] data_reg;

// define rec
initial
begin
    clk=0;
    inp=0;
    count=0;
    rec=176'b00111010000100000000000100000000000000000010000101000110000000010011011000000001001000010100011100000001001101100000000001111110111111100000100111010010000110010000000101010001;
    #225
    rec=176'b00111010000100000000000100010000000000000010000101000110000000010111111000010111110000100000000000000001111111110101111100010110000000000010000101001000000000010001100100101000;
    #225
    rec=176'b00111010000100000000000100100000000000000001100101001110011110010010001101000110001000111001011001010111011110000010001110011110110110100011111100000001101100101100101010100111;
end

// define inp
always @ (posedge clk)
begin
    if(count<22) 
    begin
        inp<=rec[DATA_WIDTH*(21-count) +:DATA_WIDTH];
        count<=count+1;
    end
    else
    begin
        count<=0;
    end
end

// open flie
integer fd;
initial
begin
    fd=$fopen("myTextFlie.txt", "w");
    #1000000
    $fclose(fd);
end

// write data to file
always @(posedge clk)
begin
    data_reg=data;
        $fdisplay(fd,"time = %t\t data = %h\t addr = %h\n",$realtime, data_reg, addr); 
end

// define clock
always #10 clk=~clk;

endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/07/2021 01:47:25 AM
// Design Name: 
// Module Name: testWritingDataToMem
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


module testWritingDataToMem();

writingDataToMem #(.data_width(data_width), .addr_width(addr_width)) wdm (.c_flag(c_flag), .addr(addr), .data(data), .wr(wr), .clk(clk));

parameter data_width = 128;
parameter addr_width = 4;
//reg [data_width-1:0] m_temp [addr_width-1:0];
//reg [7:0] cnt; //for counting addr
reg [addr_width-1:0] addr;
reg [data_width-1:0] data;
//wire [data_width*addr_width-1:0] mem;
reg wr, clk;

initial
begin  
    clk=0;
    wr=0;
    addr=0;
    #35
    wr=~wr;
    data=128'h214601360121470136007EFE09D21901;
//    data=256'b00110010_00110001_00110100_00110110_00110000_00110001_00110011_00110110_00110000_00110001_00110010_00110001_00110100_00110111_00110000_00110001_00110011_00110110_00110000_00110000_00110111_01000101_01000110_01000101_00110000_00111001_01000100_00110010_00110001_00111001_00110000_00110001;
    #35
    wr=~wr;
    #35
    wr=~wr;
    addr=1;
    data=128'h214604521671470136007EFE09ED1890;
//    data=256'b11110010_11110001_00110100_00110110_00110000_00110001_00110011_00110110_00110000_00110001_00110010_00110001_00110100_00110111_00110000_00110001_00110011_00110110_00110000_00110000_00110111_01000101_01000110_01000101_00110000_00111001_01000100_00110010_00110001_00111001_00110000_00110001;
    #35
    wr=~wr;
    addr=0;
    #35
    addr=1;
    
end

// Writing data to flie
// Define file handle integer
integer outfile;

initial begin
   // Open file output.dat for writing
   outfile = $fopen("myTextFlie.txt", "w");

   // Check if file was properly opened and if not, produce error and exit
   if (outfile == 0) begin
      $display("Error: File, output.dat could not be opened.\nExiting Simulation.");
      $finish;
   end
 
   #1000000;

   // Close file to end monitoring
   $fclose(outfile);
end

always @(posedge clk)
begin
    $display("data = %h   addr = %h\n", data, addr);
    $fwrite (outfile, "Time: %t\t Data_out = %h \t Address = %h\n", $realtime, data, addr);
end
always #10 clk=~clk;

endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/13/2021 10:41:23 AM
// Design Name: 
// Module Name: collectData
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


module collectData(addr, data, ps, wr, tc_cs, check_sum, inp,clk);

//output [DATA_WIDTH*MAX_ADDR-1:0] mem;
output addr;
output data;
output ps;
output wr;
output tc_cs;
output check_sum;
input [7:0] inp;
input clk; // this clk must be longer than clk of serial
wire [7:0] tc_cs;
assign tc_cs = -cs;
localparam DATA_WIDTH = 8;
localparam MAX_ADDR = 65536;
localparam colon = 8'b00111010;

localparam INIT = 3'b000;
localparam START = 3'b001;
localparam BYTE_COUNT = 3'b010;
localparam ADDRESS = 3'b011;
localparam TYPE = 3'b100;
localparam DATA = 3'b101;
localparam CHECKSUM = 3'b110;
localparam CMP_CHECKSUM = 3'b111;

localparam D=8'b00000000; //this record is contain data
localparam END=8'b00000001; //this record is end type

reg start_flag=0;
reg bc_flag=0;
reg addr_flag=0; // = 1 represents the address is already assigned
reg rec_flag=0;
reg data_flag=0; // = 1 represents the data is already collected
reg cs_flag=0; // = 1 represents the cs=check_sum that means data is correct
reg wr=0; // = 1 writes data to mem

reg [DATA_WIDTH-1:0] temp [0:MAX_ADDR-1];
reg addr_count=0;
reg [7:0] byte_count=0;
reg [7:0] data_type=0;
reg [7:0] check_sum=0; // checksum from record
reg [7:0] cs=0; // checksum from calculation
reg [2:0] ns=1;
reg [2:0] ps;
reg [4:0] count=0; 
reg [15:0] addr=0; // for collcting address from record
reg [DATA_WIDTH*16-1:0] data; // for collecting data 16 bytes from record


//initial
//    $readmemb("PROG_RAM.data", temp, 0, MAX_ADDR-1);
    
always @ (ns)
begin
    ps<=ns;
end

always @ (posedge clk)
begin
    case(ps)
    
    START: begin
        count<=0;
        data<=0;
        cs<=0;
        cs_flag<=0;
        if(inp==colon) ns<=BYTE_COUNT;
    end
    
    BYTE_COUNT: begin
        byte_count<=inp;
        ns<=ADDRESS;
    end

    ADDRESS: begin
    if(addr_count==0)
    begin
        addr[15:8]<=inp;
        addr_count<=addr_count+1;
    end
    else
    begin
        addr[7:0]<=inp;
        addr_count<=0;
        addr_flag<=1;
        ns<=TYPE;
    end
    end
    
    TYPE: begin
        addr_flag<=0;
        data_type<=inp;
        ns<=DATA;
    end
    
    DATA: begin
        if(count<byte_count-1) //byte count=16
        begin
            data[DATA_WIDTH*(byte_count-1-count) +:DATA_WIDTH]<=inp;
            $display("data to mem = %h",data[DATA_WIDTH*(byte_count-1-count) +:DATA_WIDTH]);
            cs<=cs+inp;
            count<=count+1;
        end
        else if(count==byte_count-1)
        begin
            data[DATA_WIDTH*(byte_count-1-count) +:DATA_WIDTH]<=inp;
            $display("data to mem = %h",data[DATA_WIDTH*(byte_count-1-count) +:DATA_WIDTH]);
            cs<=cs+inp;
            wr<=1;
//            if(-cs==check_sum) 
//            begin
//                cs_flag<=1;
//                wr<=1;
//            end
            ns<=START;
//            ns<=CHECKSUM;
        end
    end
    
//    CHECKSUM:begin
//        check_sum<=inp;
//        if(tc_cs==check_sum) 
//        begin
//            cs_flag<=1;
//            wr<=1;
//        end
//        ns<=START;
//    end
    
    endcase
end

always @ (posedge clk)
begin
    if(wr)
    begin
        //write data to mem 
        temp[addr]<=data;
        wr<=0;
        $display("wr=%d address=%d ram=%h data=%h",wr,addr,temp[addr],data);
    end
end
endmodule

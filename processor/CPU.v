`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/26/2021 10:43:02 PM
// Design Name: 
// Module Name: CPU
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


module CPU(p_address, p_data, d_address, d_data, mem_wr, nreset,clock);
output [31:0] p_address;
input [31:0] p_data;
output [31:0] d_address;
inout [31:0] d_data;
output mem_wr;

input clock;
input nreset;

wire [31:0] instruction;
// instruction fields

//            +-------------------------------------------------+
//            |                        32 bits                  |
//            +-------------------------------------------------+
//            +-------------------------------------------------+
//3R-type:    | opcode(6) | RS(5)| RT(5) | RD(5) | reserved3(11) |
//            +-------------------------------------------------+
//            +-------------------------------------------------+
//2R-type:    | opcode(6) | RS(5)| RT(5) |    reserved2(16)      |
//            +-------------------------------------------------+
//            +-------------------------------------------------+
//I-type:     | opcode(6) | RS(5)| RT(5) |        imm(16)       |
//            +-------------------------------------------------+
//            +-------------------------------------------------+
//J-type      | opcode(6) |           address(26)               |
//            +-------------------------------------------------+

wire [5:0] opcode;
wire [4:0] RS;
wire [4:0] RT;
wire [4:0] RD;
wire [10:0] reserved;
wire [15:0] reserved2;
wire [15:0] imm;
wire [25:0] addr;

assign {opcode, RS, RT, RD, reserved}=instruction;
assign {reserved2}=instruction[15:0];
assign imm=instruction[15:0];
assign address=instruction[25:0];


// PC data path
parameter OFFSET=1;
reg [31:0] pc;
wire sel_addpc; //comp flag
wire [29:0] pc_add;
wire [29:0] pc_add_b;
wire pc_cout;

assign p_address=pc;
assign instruction=p_data;

adder #(.WIDTH(30)) PCADDER(pc_add, pc_out, pc[31:2], pc_add_b, 1'b1);
mux2_1 #(.WIDTH(30)) MUXADDPC(pc_add, 30'b0, OFFSET, sel_addpc);

// PC Register
always @(posedge clock)
begin
    if (nreset==0)
    begin
        pc=0;
    end
    else
    begin
        pc=pc_add;
    end
end

// Main data path

wire [31:0] imm_ext;
wire [1:0] ex_ops;
extender EXTENDER(imm_ext, imm, rs, ex_ops);

reg z_flag; //?????????????????????????? operation ????? ?????????? 
reg c_flag; //??????????????

wire reg_wr;
wire [1:0] sel_data;
wire sel_b;
wire sel_wr;
wire [2:0] alu_ops;
wire z_new;
wire c_new;

wire [31:0] A;
wire [31:0] B;
wire [31:0] B_selected;
wire [31:0] data_selected;
wire [31:0] data_S;
wire [31:0] data_M;
wire [31:0] data_mem;
wire [31:0] q; //result of qubit after measurement
wire [4:0] rw;

assign d_address=data_S;
assign data_M=d_data;
assign d_data=(mem_wr==1)?B:32'bz;

mux2_1 #(.WIDTH(5)) MUXRW(rt, rd, sel_wr);
regfiles REGFILE(A, B, data_selected, rs, rt, rw, ~reg_wr, clock);
mux2_1 MUXALU(B_selected, B, imm_ext, sel_b);
mux4_1 MUXDATA(data_selected, data_S, imm_ext, data_M, q, sel_data);
ALU alu(data_S, z_new, c_new, A, B_selected, c_flag, alu_ops);
control CONTROLUNIT(sel_b, sel_wr, mem_wr, reg_wr, alu_ops, sel_d, opcode); // not finish

//flag
always@ (posedge clock)
begin
    if (nreset==1)
    begin
        z_flag=0;
        c_flag=0;
    end
    else
    begin
        z_flag=z_new;
        c_flag=c_new;
    end
end

endmodule

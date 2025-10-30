`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/28/2021 03:40:51 PM
// Design Name: 
// Module Name: control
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


module control(sel_r, sel_wr, mem_wr, reg_wr, alu_ops, sel_d, opcode);
output reg sel_r;
output reg sel_wr;
output reg mem_wr;
output reg reg_wr;
output reg [3:0] alu_ops;
output reg [1:0] sel_d;
input [5:0] opcode;

localparam CMPFBR=6'b000000;
localparam BR=6'b110000;
localparam LDI=6'b100000;
localparam LDUI=6'b100100;
localparam LD=6'b101000;
localparam ST=6'b101100;
localparam FMR=6'b011000;
localparam AND=6'b000010;
localparam OR=6'b000010;
localparam XOR=6'b000110;
localparam NOT=6'b010100;
localparam ADD=6'b001000;
localparam SUB=6'b001010;

// sel_r
always@ (opcode)
begin
    case(opcode)
        LDI: sel_r=1;
        LD: sel_r=1;
        ST: sel_r=1;
        FMR: sel_r=1'bx;
        default: sel_r=0;
    endcase
end

//sel_wr
always@(opcode)
begin
    case(opcode)
        NOT: sel_wr=1;
        FMR: sel_wr=1;
        default: sel_wr=0;
    endcase
end

// mem_wr
always@ (opcode)
begin
    case(opcode)
        ST: mem_wr=1;
        FMR: mem_wr=1'bx;
        AND: mem_wr=1'bx;
        OR: mem_wr=1'bx;
        XOR: mem_wr=1'bx;
        NOT: mem_wr=1'bx;
        ADD: mem_wr=1'bx;
        SUB: mem_wr=1'bx;
        default: mem_wr=0;
    endcase
end

// reg_wr
always@ (opcode)
begin
    case(opcode)
        ST: reg_wr=0;
        default: reg_wr=1;
    
    endcase
end

//alu_ops
always@ (opcode)
begin
    case(opcode)
        CMPFBR: alu_ops=3'b110;
        LD: alu_ops=3'b000;
        ST: alu_ops=3'b000;
        AND: alu_ops=3'b010;
        OR: alu_ops=3'b011;
        XOR: alu_ops=3'b100;
        NOT: alu_ops=3'b101;
        ADD: alu_ops=3'b000;
        SUB: alu_ops=3'b001;
        default: alu_ops=3'bxxx;
    endcase
end

// sel_d
always@ (opcode)
begin
    case(opcode)
        LDI: sel_d=2'b01;
        LD: sel_d=2'b10;
        ST: sel_d=2'bxx;
        FMR: sel_d=2'b11;
        default: sel_d=2'b00;
    endcase
end

endmodule

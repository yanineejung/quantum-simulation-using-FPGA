`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/31/2021 11:51:27 AM
// Design Name: 
// Module Name: gen_outer_product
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

// find tensor product A X B
module gen_outer_product(
   output [FP*SIZE_OtP-1:0] OtP,
   output addr_a,
   output addr_b,
   output addr_temp,
   output r_a,
   output r_b,
   output c_a,
   output c_b,
   output c_flag,
   input [FP*SIZE_A-1:0] A,
   input [FP*SIZE_B-1:0] B,
   input clk
   );

// set parameters
parameter WIDTH_A = 2;
parameter WIDTH_B = 2;
parameter FP = 16;

// set of localparameters
localparam SIZE_A = WIDTH_A*WIDTH_A;
localparam SIZE_B = WIDTH_B*WIDTH_B;
localparam SIZE_OtP = SIZE_A*SIZE_B; 
localparam N_addr = $clog2(SIZE_OtP);
localparam N_addr_rA = $clog2(WIDTH_A);
localparam N_addr_rB = $clog2(WIDTH_B);
localparam N_addr_cA = $clog2(WIDTH_A);
localparam N_addr_cB = $clog2(WIDTH_B);
localparam N_addr_temp = N_addr_rA + N_addr_rB + N_addr_cA + N_addr_cB;
localparam N_addr_A = $clog2(SIZE_A);
localparam N_addr_B = $clog2(SIZE_B);

// internal variables
reg [N_addr-1:0] addr = 0;
reg [N_addr_A-1 :0] addr_a;
reg [N_addr_B-1 :0] addr_b;
reg [N_addr_cA-1:0] c_a = 0;
reg [N_addr_cB-1:0] c_b = 0;
reg [N_addr_rA-1:0] r_a = 0;
reg [N_addr_rB-1:0] r_b = 0;
reg [N_addr_temp-1:0] addr_temp = 0;
reg [2*FP*SIZE_OtP-1:0] OtP_temp;
reg [2*FP-1:0] res;
reg c_flag = 0; //complete flag

// assign c_flag = ();

// increase address of outer product for collect the value.
always @(posedge clk)
begin
    addr_temp <= addr_temp + 1;
end

// describes behavior of row and col of inputs (A and B). 
always @(c_a, c_b, r_a, r_b, addr_temp, addr_a, addr_b)
begin
    r_a = addr_temp[N_addr_temp - 1 -:N_addr_rA];
    r_b = addr_temp[N_addr_temp - N_addr_rA - 1 -:N_addr_rB];
    c_a = addr_temp[N_addr_temp - N_addr_rA - N_addr_rB - 1 -:N_addr_cA];
    c_b = addr_temp[N_addr_temp - N_addr_rA - N_addr_rB - N_addr_cA - 1 -:N_addr_cB];
end

// define address of inputs (A and B) that use for calculating.
always @(c_a, c_b, r_a, r_b, addr_a, addr_b)
fork
    addr_a = r_a*WIDTH_A + c_a;
    addr_b = r_b*WIDTH_B + c_b;
//    addr_a = {r_a, c_a};
//    addr_b = {r_b, c_b};
join

// calculate the outer product of A and B
always @(posedge clk)
fork
    res = A[FP*addr_a +: FP] * B[FP*addr_b +: FP];
    OtP_temp[FP*addr_temp +: FP] = res[FP-1:0];
//    OtP_temp[2*FP*addr_temp +: 2*FP] = A[FP*addr_a +: FP] * B[FP*addr_b +: FP];
//    if (&OtP_temp != 1'bX)
//    begin
//        c_flag = ~c_flag;
//    end
join

assign OtP = OtP_temp;

endmodule
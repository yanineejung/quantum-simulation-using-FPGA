`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/05/2021 10:36:30 PM
// Design Name: 
// Module Name: teat_gen_outer_product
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


module test_gen_outer_product();
gen_outer_product #(.WIDTH_A(WIDTH_A), .WIDTH_B(WIDTH_B), .FP(FP)) 
Gen_out (.OtP(OtP), 
        .addr_a(addr_a), 
        .addr_b(addr_b), 
        .addr_temp(addr_temp), 
        .r_a(r_a), 
        .r_b(r_b), 
        .c_a(c_a), 
        .c_b(c_b), 
        .c_flag(c_flag), 
        .A(A), 
        .B(B), 
        .clk(clk));

// set parameters
parameter WIDTH_A = 3;
parameter WIDTH_B = 2;
parameter FP = 4;

// set of localparameters
localparam SIZE_A = WIDTH_A*WIDTH_A;
localparam SIZE_B = WIDTH_B*WIDTH_B;
localparam SIZE_OtP = SIZE_A*SIZE_B; 

// signal for simulation
wire [FP*SIZE_OtP-1:0] OtP;
reg [FP*SIZE_A-1:0] A;
reg [FP*SIZE_B-1:0] B;
reg clk;

initial
begin
    clk=0;
    A=36'h987654321;
    B=16'h4321;
end

// define clk
always #5
clk=~clk;

endmodule

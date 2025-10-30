`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/18/2021 11:29:42 PM
// Design Name: 
// Module Name: Y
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


module Y(res, clock);

output reg [FP*SIZE-1:0] res;
input clock;

parameter T=0;
parameter N_QUBIT=3;
parameter FP=32;
parameter WIDTH=2**N_QUBIT;
parameter SIZE=(2**N_QUBIT)*(2**N_QUBIT);

// internal variables
reg [FP*SIZE-1:0] temp;
reg [FP-1:0] Res1 [SIZE-1:0];
reg [N_QUBIT-1:0] row, col;

// describe Y gate
integer addr;
always@ (posedge clock)
begin
    for(addr=0;addr<SIZE;addr=addr+1)
    begin    
        {row,col}=addr;
        if(T==0)
        begin
            if(row[N_QUBIT-1:T+1]==col[N_QUBIT-1:T+1])
            begin
                if((row[T]==0 && col[T]==0) || (row[T]==1 && col[T]==1) )
                begin
                    Res1[addr]=32'b0; // Re=0 Im=0
                end 
                
                else if(row[T]==0 && col[T]==1)
                begin
                    Res1[addr]=32'b0_0_0000000000000_1_1_00000000000000; // Re=0 Im=-1
                end 
                
                else if(row[T]==1 && col[T]==0)
                begin
                    Res1[addr]=32'b0_0_0000000000000_0_1_00000000000000; // Re=0 Im=1
                end
            end
            
            else
            begin
                Res1[addr]=32'b0; // Re=0 Im=0
            end     
        end
        
        else if(T==N_QUBIT-1)
        begin
            if(row[N_QUBIT-2:0]==col[N_QUBIT-2:0])
            begin
                if((row[T]==0 && col[T]==0) || (row[T]==1 && col[T]==1) )
                begin
                    Res1[addr]=32'b0; // Re=0 Im=0
                end 
                else if(row[T]==0 && col[T]==1)
                begin
                    Res1[addr]=32'b0_0_0000000000000_1_1_00000000000000; // Re=0 Im=-1
                end 
                
                else if(row[T]==1 && col[T]==0)
                begin
                    Res1[addr]=32'b0_0_0000000000000_0_1_00000000000000; // Re=0 Im=1
                end 
            end
   
            else
            begin
                Res1[addr]=32'b0; // Re=0 Im=0
            end 
        end
        
        else
        begin
            if((row[N_QUBIT-1:T+1]==col[N_QUBIT-1:T+1]) && (row[T-1:0]==col[T-1:0]))
            begin
                if((row[T]==0 && col[T]==0) || (row[T]==1 && col[T]==1) )
                begin
                    Res1[addr]=32'b0; // Re=0 Im=0
                end 
                else if(row[T]==0 && col[T]==1)
                begin
                    Res1[addr]=32'b0_0_0000000000000_1_1_00000000000000; // Re=0 Im=-1
                end 
                
                else if(row[T]==1 && col[T]==0)
                begin
                    Res1[addr]=32'b0_0_0000000000000_0_1_00000000000000; // Re=0 Im=1
                end
            end
            
            else
            begin
                Res1[addr]=32'b0; // Re=0 Im=0
            end   
        end   
        temp[(addr)*FP +: FP] = Res1[addr]; // Ascending 0123456789abcdef     
    end 
    res=temp;
end
endmodule

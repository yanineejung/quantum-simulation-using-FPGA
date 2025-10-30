`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/07/2021 07:24:23 PM
// Design Name: 
// Module Name: H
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
//        +---+
//        |   |
// n ---> |   |
//        | H | --->matrix
// T ---> |   |       
//        |   |    
//        +---+   
//////////////////////////////////////////////////////////////////////////////////
//EXAMPLE 1 qubit
//----------------------------SIZE------------------------
// --FP--
//| Re11 | Im11 | Re10 | Im10 | Re01 | Im01 | Re00 | Im00 |

module H(res, clock);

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

// describe H gate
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
                if((row[T]==0 && col[T]==0) || (row[T]==0 && col[T]==1) || (row[T]==1 && col[T]==0))
                begin
                    Res1[addr]=32'b0_0_10110101000001_0_0_00000000000000; // Re = 0.707 Im = 0
//                    Res1[addr]=8'b10110101;
                end 
                else if(row[T]==1 && col[T]==1)
                begin
                    Res1[addr]=32'b1_0_10110101000001_0_0_00000000000000; // Re = -0.707 Im = 0

//                    Res1[addr]=-8'b1011_0101;
                end 
            end
            
            else
            begin
                Res1[addr]=20'b0;
            end     
        end
        
        else if(T==N_QUBIT-1)
        begin
            if(row[N_QUBIT-2:0]==col[N_QUBIT-2:0])
            begin
                if((row[T]==0 && col[T]==0) || (row[T]==0 && col[T]==1) || (row[T]==1 && col[T]==0))
                begin
                    Res1[addr]=32'b0_0_10110101000001_0_0_00000000000000; // Re = 0.707 Im = 0                   
//                    Res1[addr]=8'b1011_0101;
                end 
                else if(row[T]==1 && col[T]==1)
                begin
                    Res1[addr]=32'b1_0_10110101000001_0_0_00000000000000; // Re = -0.707 Im = 0                   
//                    Res1[addr]=-8'b1011_0101;
                end 
            end
            
            else
            begin
                Res1[addr]=20'b0;
            end 
        end
        
        else
        begin
            if((row[N_QUBIT-1:T+1]==col[N_QUBIT-1:T+1]) && (row[T-1:0]==col[T-1:0]))
            begin
                if((row[T]==0 && col[T]==0) || (row[T]==0 && col[T]==1) || (row[T]==1 && col[T]==0))
                begin
                    Res1[addr]=32'b0_0_10110101000001_0_0_00000000000000; // Re = 0.707 Im = 0
//                    Res1[addr]=8'b1011_0101;
                end 
                else if(row[T]==1 && col[T]==1)
                begin
                    Res1[addr]=32'b1_0_10110101000001_0_0_00000000000000; // Re = -0.707 Im = 0

//                    Res1[addr]=-8'b1011_0101;
                end
            end
            
            else
            begin
                Res1[addr]=20'b0;
            end   
        end   
        temp[(addr)*FP +: FP] = Res1[addr]; // Ascending 0123456789abcdef      
    end 
    res=temp;
end
endmodule

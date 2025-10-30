`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/15/2021 08:25:30 AM
// Design Name: 
// Module Name: CX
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


module CX(res, clock);

output reg [FP*SIZE-1:0] res;
input clock;

parameter C=1;
parameter T=0;
parameter N_QUBIT=3;
parameter FP=32;
parameter WIDTH=2**N_QUBIT;
parameter SIZE=(2**N_QUBIT)*(2**N_QUBIT);

// internal variables
reg [FP*SIZE-1:0] temp;
reg [FP-1:0] Res1 [SIZE-1:0];
reg [N_QUBIT-1:0] row, col;

// describe CX gate
integer addr;
always@ (posedge clock)
begin
    for(addr=0;addr<SIZE;addr=addr+1)
    begin    
        {row,col}=addr;
        if(row[C]==col[C]) //if control is the same between before and after
        begin
            if(row[C]==0) //control = 0 value isn't change
            begin
                if(T==0) //target qubit is at the rightmost
                begin
                    if(row[N_QUBIT-1:T+1]==col[N_QUBIT-1:T+1])
                    begin
                        if(row[T]==col[T])
                        begin
                            Res1[addr]=32'b0_1_00000000000000_0_0_00000000000000; // Re=1 Im=0
                        end
                        else
                        begin
                            Res1[addr]=32'b0; // Re=0 Im=0
                        end
                    end
                    else
                    begin
                        Res1[addr]=32'b0; // Re=0 Im=0
                    end
                end
                
                else if(T==N_QUBIT-1) //target qubit is at the leftmost
                begin
                    if(row[N_QUBIT-2:0]==col[N_QUBIT-2:0])
                    begin
                        if(row[T]==col[T])
                        begin
                            Res1[addr]=32'b0_1_00000000000000_0_0_00000000000000; // Re=1 Im=0
                        end
                        else
                        begin
                            Res1[addr]=32'b0; // Re=0 Im=0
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
                        if(row[T]==col[T])
                        begin
                            Res1[addr]=32'b0_1_00000000000000_0_0_00000000000000; // Re=1 Im=0
                        end
                        else
                        begin
                            Res1[addr]=32'b0; // Re=0 Im=0
                        end
                    end
                    else
                    begin
                        Res1[addr]=32'b0; // Re=0 Im=0
                    end
                end                  
            end //end C==0
            
            else if(row[C]==1) //control=1 value is changed
            begin
                if(T==0) //target qubit is at the rightmost
                begin
                    if(row[N_QUBIT-1:T+1]==col[N_QUBIT-1:T+1])
                    begin
                        if(row[T]!=col[T])
                        begin
                            Res1[addr]=32'b0_1_00000000000000_0_0_00000000000000; // Re=1 Im=0
                        end
                        else
                        begin
                            Res1[addr]=32'b0; // Re=0 Im=0
                        end
                    end
                    else
                    begin
                        Res1[addr]=32'b0; // Re=0 Im=0
                    end
                end
                
                else if(T==N_QUBIT-1) //target qubit is at the leftmost
                begin
                    if(row[N_QUBIT-2:0]==col[N_QUBIT-2:0])
                    begin
                        if(row[T]!=col[T])
                        begin
                            Res1[addr]=32'b0_1_00000000000000_0_0_00000000000000; // Re=1 Im=0
                        end
                        else
                        begin
                            Res1[addr]=32'b0; // Re=0 Im=0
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
                        if(row[T]!=col[T])
                        begin
                            Res1[addr]=32'b0_1_00000000000000_0_0_00000000000000; // Re=1 Im=0
                        end
                        else
                        begin
                            Res1[addr]=32'b0; // Re=0 Im=0
                        end
                    end
                    else
                    begin
                        Res1[addr]=32'b0; // Re=0 Im=0
                    end
                end    
                
            end //end C==1   
            
        end //end control qubit before=after
        
//        else if(row[C]!=col[C]) //if control qubit is changed
        else
        begin
            Res1[addr]=32'b0; // Re=0 Im=0
        end
        
        temp[(addr)*FP +: FP] = Res1[addr]; // Ascending 0123456789abcdef      
    end 
    res=temp;
end
endmodule

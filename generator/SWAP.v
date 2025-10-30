`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/24/2021 03:59:16 PM
// Design Name: 
// Module Name: SWAP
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


module SWAP(res, clock);
output reg [FP*SIZE-1:0] res;
input clock;

parameter T1=1;
parameter T2=0;
parameter FP=4;
parameter N_QUBIT=3;
parameter WIDTH=2**N_QUBIT;
parameter SIZE=2**N_QUBIT*2**N_QUBIT;

// internal variables
reg [FP*SIZE-1:0] temp;
reg [FP-1:0] Res1 [SIZE-1:0];

integer row, col, addr;

always @(posedge clock)
begin
    for(row=0; row<WIDTH; row=row+1)
    begin
        for(col=0; col<WIDTH; col=col+1)
        begin
            addr=WIDTH*row+col;
            if (T1<T2)
            begin 
                if (T1==0 && T2==N_QUBIT-1)
                begin
                    if (row[T2-1:T1+1] == col[T2-1:T1+1]) // check the rest of T1 and T2 is equal??
                    begin
	               	    if(row[T1]==col[T2] && row[T2]==col[T1])
                        begin
                            Res1[addr]=1;
                        end
                        else
                        begin
                            Res1[addr]=0;
                        end
                    end
                    else
                    begin
                        Res1[addr]=0;
                    end
                end
                
                else if(T1==0 && (T2<N_QUBIT-1 && T2!=T1))
                begin
                    if(T1+1==T2) // check T1 is close T2
	                begin
	                    if (row[WIDTH-1:T2+1]==col[WIDTH-1:T2+1])
	               	    begin
	               	        if(row[T1]==col[T2] && row[T2]==col[T1])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end      
	               	    end
	               	    else
	               	    begin
	               	       Res1[addr]=0;
	               	    end	
	                end // end T1 is close T2
		            else // T1 isn't close T2
		            begin 
		                if ((row[WIDTH-1:T2+1]==col[WIDTH-1:T2+1]) && (row[T2-1:T1+1]==col[T2-1:T1+1]))
		                begin
	               	        if(row[T1]==col[T2] && row[T2]==col[T1])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
		                end
		                else
		                begin
		                    Res1[addr]=0;
		                end
		            end // end T1 isn't close T2	      
                end
                
                else if (T2==N_QUBIT-1)
                begin
                    if(T1+1==T2) // check T1 is close with T2
                    begin
                        if(row[T1-1:0]==col[T1-1:0])
                        begin
	               	        if(row[T1]==col[T2] && row[T2]==col[T1])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
		                end
		                else
		                begin
		                    Res1[addr]=0;
		                end
                    end
                    
                    else
                    begin
                        if((row[T2-1:T1+1]==col[T2-1:T1+1])&&(row[T1-1:0]==col[T1-1:0]))
                        begin
	               	        if(row[T1]==col[T2] && row[T2]==col[T1])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
		                end
		                else
		                begin
		                    Res1[addr]=0;
		                end
                    end    
                end
                
                else // T1 isn't the least bit and T2 isn't the most bit
                begin
                    if(T1+1==T2)// check T1 is close with T2
                    begin
                        if((row[WIDTH-1:T2+1]==col[WIDTH-1:T2+1]) && (row[T1-1:0]==col[T1-1:0]))
                        begin
                            if(row[T1]==col[T2] && row[T2]==col[T1])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
                        end
                        else
		                begin
		                    Res1[addr]=0;
		                end    
                    end // end check T1 is close with T2
                    
                    else
                    begin
                        if((row[WIDTH-1:T2+1]==col[WIDTH-1:T2+1]) && (row[T2-1:T1+1]==col[T2-1:T1+1]) && (row[T1-1:0]==col[T1-1:0]))
                        begin
	               	        if(row[T1]==col[T2] && row[T2]==col[T1])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
		                end
		                else
		                begin
		                    Res1[addr]=0;
		                end          
                    end
                end    
            end //T1<T2
            
            
            else if (T1>T2)
            begin 
                if (T2==0 && T1==N_QUBIT-1)
                begin
                    if (row[T1-1:T2+1] == col[T1-1:T2+1]) // check the rest of T1 and T2 is equal??
                    begin
	               	    if(row[T2]==col[T1] && row[T1]==col[T2])
                        begin
                            Res1[addr]=1;
                        end
                        else
                        begin
                            Res1[addr]=0;
                        end
                    end
                    else
                    begin
                        Res1[addr]=0;
                    end
                end
                
                else if(T2==0 && (T1<N_QUBIT-1 && T1!=T2))
                begin
                    if(T2+1==T1) // check T1 is close T2
	                begin
	                    if (row[WIDTH-1:T1+1]==col[WIDTH-1:T1+1])
	               	    begin
	               	        if(row[T2]==col[T1] && row[T1]==col[T2])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end      
	               	    end
	               	    else
	               	    begin
	               	       Res1[addr]=0;
	               	    end	
	                end // end T1 is close T2
		            else // T1 isn't close T2
		            begin 
		                if ((row[WIDTH-1:T1+1]==col[WIDTH-1:T1+1]) && (row[T1-1:T2+1]==col[T1-1:T2+1]))
		                begin
	               	        if(row[T2]==col[T1] && row[T1]==col[T2])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
		                end
		                else
		                begin
		                    Res1[addr]=0;
		                end
		            end // end T1 isn't close T2	      
                end
                
                else if (T1==N_QUBIT-1)
                begin
                    if(T2+1==T1) // check T1 is close with T2
                    begin
                        if(row[T2-1:0]==col[T2-1:0])
                        begin
	               	        if(row[T2]==col[T1] && row[T1]==col[T2])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
		                end
		                else
		                begin
		                    Res1[addr]=0;
		                end
                    end
                    
                    else
                    begin
                        if((row[T1-1:T2+1]==col[T1-1:T2+1])&&(row[T2-1:0]==col[T2-1:0]))
                        begin
	               	        if(row[T2]==col[T1] && row[T1]==col[T2])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
		                end
		                else
		                begin
		                    Res1[addr]=0;
		                end
                    end    
                end
                
                else // T1 isn't the least bit and T2 isn't the most bit
                begin
                    if(T2+1==T1)// check T1 is close with T2
                    begin
                        if((row[WIDTH-1:T1+1]==col[WIDTH-1:T1+1]) && (row[T2-1:0]==col[T2-1:0]))
                        begin
                            if(row[T2]==col[T1] && row[T1]==col[T2])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
                        end
                        else
		                begin
		                    Res1[addr]=0;
		                end    
                    end // end check T1 is close with T2
                    
                    else
                    begin
                        if((row[WIDTH-1:T1+1]==col[WIDTH-1:T1+1]) && (row[T1-1:T2+1]==col[T1-1:T2+1]) && (row[T2-1:0]==col[T2-1:0]))
                        begin
	               	        if(row[T2]==col[T1] && row[T1]==col[T2])
                            begin
                                Res1[addr]=1;
                            end
                            else
                            begin
                                Res1[addr]=0;
                            end
		                end
		                else
		                begin
		                    Res1[addr]=0;
		                end          
                    end
                end    
            end //T1>T2
            else
            begin
                Res1[addr]=0;
            end
            temp[(addr)*FP +: FP] = Res1[addr]; // Ascending 0123456789abcdef

        end // end col
    end // end row
    assign res=temp;
end
endmodule

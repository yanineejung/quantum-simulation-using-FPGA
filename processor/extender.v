`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01/27/2021 02:08:09 PM
// Design Name: 
// Module Name: extender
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


module extender(data32, data16, rs, ext_ops);
output reg [31:0] data32;
input [15:0] data16;
input [15:0] rs;
input [1:0] ext_ops;

always@(ext_ops or data16)
begin
    case(ext_ops)
        2'b01: data32={data16[15], data16};
        2'b10: data32={data16, {16{1'b0}}};
        2'b11: data32={data16, rs};
        default: data32={{16{1'b0}}, data16};
    endcase
end

endmodule

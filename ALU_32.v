`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.07.2026 18:11:39
// Design Name: 
// Module Name: ALU_32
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


module ALU_32(result,ack,zero,carry,negative,overflow,op,a,b,en);

output reg [32:0] result;
output reg ack,overflow,carry,negative,zero;
input [31:0]a,b;
input [3:0]op;
input en;

always @(*)
    begin
     overflow = 1'b0;
        case(op)
        
        4'b0000:
        begin
            result={1'b0,a}+{1'b0,b};
            overflow=~(a[31]^b[31])&(a[31]^result[31]);
        end
        4'b0001:
        begin
             result={1'b0,a}-{1'b0,b};
             overflow=(a[31]^b[31])&(a[31]^result[31]);
        end
             
        4'b0010:result = {1'b0, a} + 33'd1;
        4'b0011:result = {1'b0, a} - 33'd1;
        4'b0100:result = (a == b) ? 33'd1 : 33'd0;
        4'b0101:result = {1'b0, ~a};
        4'b0110: result = {1'b0, a & b};
        4'b0111: result = {1'b0, a | b};
        4'b1000: result = {1'b0, a ^ b};
        4'b1001: result = {1'b0, ~(a & b)};
        4'b1010: result = {1'b0, ~(a | b)};
        4'b1011: result = {1'b0, ~(a ^ b)};
        4'b1100: result = {1'b0, a << 1};
        4'b1101: result = {1'b0, a >> 1};
        4'b1110:result=(a>b)?33'd1:33'd0;
        4'b1111:result=(a<b)?33'd1:33'd0;
        
         default:
             
             result=33'hxxxxxxxx;
               
        endcase
        
         zero=(result[31:0]==32'd0);
         carry=(result[32]);
         negative=(result[31]);
                      
          ack=en;
          
   end
        
endmodule

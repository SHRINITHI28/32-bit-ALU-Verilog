`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.07.2026 18:41:22
// Design Name: 
// Module Name: alu32bit_tb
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



module ALU_32_tb;

wire [32:0]result;
wire ack;
wire overflow,carry,negative,zero;

reg [31:0]a,b;
reg [3:0]op;
reg en;

ALU_32 uut(

    .result(result),
    .op(op),
    .en(en),
    .ack(ack),
    .overflow(overflow),
    .a(a),
    .b(b),
    .carry(carry),
    .negative(negative),
    .zero(zero)
    );
    
    initial
   
    begin
        $monitor("Time=%0t | op=%b | A=%d | B=%d | Result=%d | Z=%b C=%b N=%b V=%b ACK=%b",
                 $time, op, a, b, result, zero, carry, negative, overflow, ack);
        
    
    en=1;
    
    a=20;
    b=10;
    
    op=4'b0000;
    #10;
    
    op=4'b0001;
    #10;
    
    op=4'b0010;
    #10;
        
    op=4'b0011;
    #10;
    
    a=25;
    b=25;
    
    op=4'b0100;
    #10;
    
    a = 32'h0000000F;
    b = 32'd0;
    op = 4'b0101;
    #10;
    
     a = 20;
           b = 10;
   
           op = 4'b0110;    
           #10;
   
           op = 4'b0111;    
           #10;
   
           op = 4'b1000;    
           #10;
   
           op = 4'b1001;    
           #10;
   
           op = 4'b1010;    
           #10;
   
           op = 4'b1011;    
           #10;
   
       
           a = 32'd20;
   
           op = 4'b1100;    
           #10;
   
           op = 4'b1101;    
           #10;
   
           a = 30;
           b = 10;
   
           op = 4'b1110;    
           #10;
   
           op = 4'b1111;    
           #10;
   
           a = 50;
           b = 50;
   
           op = 4'b0001;    
           #10;
   
           a = 32'hFFFFFFFF;
           b = 32'h00000001;
   
           op = 4'b0000;
           #10;
   
           a = 32'h7FFFFFFF;
           b = 32'h00000001;
   
           op = 4'b0000;
           #10;
   
           a = 10;
           b = 20;
   
           op = 4'b0001;
           #10;
   
           en = 0;
           #10;
   
           $stop;
           
           
         end
         
   endmodule

    
    
    
    
    
    
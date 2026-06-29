`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.06.2026 17:00:31
// Design Name: 
// Module Name: piso_4bit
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


module piso_4bit(
input clk,rst,load,input [3:0] din,output sout
    );
    reg [3:0]q ;
    
    always@(posedge clk)
    begin 
    if(rst)
    q <= 4'b0000;
    
    else if(load)
    q <= din;
    
    else 
    q <= {q[2:0],1'b0};
    end
    
    assign sout = q[3];
    
    
endmodule

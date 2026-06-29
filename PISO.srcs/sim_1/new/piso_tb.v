`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.06.2026 17:19:30
// Design Name: 
// Module Name: piso_tb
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


module piso_tb(
);
reg clk,rst,load;
reg [3:0]din;
wire sout;

piso_4bit dut(clk,rst,load,din,sout);

initial
begin
{clk} = 0;
end

always #5 clk = ~clk;

initial
begin
$monitor("clk is %b,rst is %b,load is %b,din is %b,sout is %b",clk,rst,load,din,sout);

rst = 1;
load = 0;
din = 4'b0000;

#10;
rst = 0;

load = 1;
din = 4'b1011;

#10;

// Start shifting
load = 0;

#50;

$finish;

end

endmodule
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:53:37
// Design Name: 
// Module Name: tb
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
module cpu_tb;

reg clk;
reg rst;

cpu_top dut(
    .clk(clk),
    .rst(rst)
);

always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;

    #20;
    rst = 0;

    // Run processor
    #500;

    $finish;

end

endmodule

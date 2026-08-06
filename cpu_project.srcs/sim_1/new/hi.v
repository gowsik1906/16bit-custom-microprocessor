`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:48:55
// Design Name: 
// Module Name: hi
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
module hi_register(

    input clk,
    input rst,

    input hi_load,

    input [15:0] hi_in,

    output reg [15:0] hi_out

);

always @(posedge clk or posedge rst)
begin

    if(rst)
        hi_out <= 16'd0;

    else if(hi_load)
        hi_out <= hi_in;

end

endmodule
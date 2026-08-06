`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:49:52
// Design Name: 
// Module Name: lo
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
module lo_register(

    input clk,
    input rst,

    input lo_load,

    input [15:0] lo_in,

    output reg [15:0] lo_out

);

always @(posedge clk or posedge rst)
begin

    if(rst)
        lo_out <= 16'd0;

    else if(lo_load)
        lo_out <= lo_in;

end

endmodule

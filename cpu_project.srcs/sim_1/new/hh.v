`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:30:24
// Design Name: 
// Module Name: hh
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
module pc_r(

    input clk,
    input rst,

    input pc_load,
    input [15:0] pc_in,

    output reg [15:0] pc_out

);

always @(posedge clk or posedge rst)
begin

    if(rst)
        pc_out <= 16'd0;

    else if(pc_load)
        pc_out <= pc_in;

    else
        pc_out <= pc_out + 1;

end

endmodule

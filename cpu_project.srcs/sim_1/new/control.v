`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:46:20
// Design Name: 
// Module Name: control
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
module control_unit(

    input [38:0] instruction,

    output halt,

    output [3:0] jump_type,

    output pc_load,
    output lo_load,
    output hi_load,
    output status_load,

    output reg_write,

    output [1:0] write_data_sel,

    output [1:0] dest_sel,
    output [1:0] srcb_sel,
    output [1:0] srca_sel,

    output [4:0] alu_op,

    output [15:0] immediate

);

assign halt           = instruction[38];

assign jump_type      = instruction[37:34];

assign pc_load        = instruction[33];

assign lo_load        = instruction[32];
assign hi_load        = instruction[31];

assign status_load    = instruction[30];

assign reg_write      = instruction[29];

assign write_data_sel = instruction[28:27];

assign dest_sel       = instruction[26:25];

assign srcb_sel       = instruction[24:23];
assign srca_sel       = instruction[22:21];

assign alu_op         = instruction[20:16];

assign immediate      = instruction[15:0];

endmodule


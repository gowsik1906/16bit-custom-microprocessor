`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:27:44
// Design Name: 
// Module Name: regf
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
module register_file(

    input clk,
    input rst,

    input [1:0] rs1_sel,
    input [1:0] rs2_sel,
    input [1:0] rd_sel,

    input [15:0] write_data,
    input reg_write,

    output [15:0] rs1_data,
    output [15:0] rs2_data

);

reg [15:0] regs [0:3];

integer i;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        for(i=0;i<4;i=i+1)
            regs[i] <= 16'd0;
    end
    else if(reg_write)
    begin
        regs[rd_sel] <= write_data;
    end
end

assign rs1_data = regs[rs1_sel];
assign rs2_data = regs[rs2_sel];

endmodule

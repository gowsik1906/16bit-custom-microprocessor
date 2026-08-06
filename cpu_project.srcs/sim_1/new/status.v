`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:48:02
// Design Name: 
// Module Name: status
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
module status_register(

    input clk,
    input rst,

    input status_load,

    input N_in,
    input Z_in,
    input C_in,
    input V_in,

    output reg N,
    output reg Z,
    output reg C,
    output reg V

);

always @(posedge clk or posedge rst)
begin

    if(rst)
    begin
        N <= 1'b0;
        Z <= 1'b0;
        C <= 1'b0;
        V <= 1'b0;
    end

    else if(status_load)
    begin
        N <= N_in;
        Z <= Z_in;
        C <= C_in;
        V <= V_in;
    end

end

endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:31:38
// Design Name: 
// Module Name: jj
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
module rom_code(

    input  [15:0] addr,
    output reg [38:0] data

);

always @(*)
begin

    case(addr)



    // LOADI R0,5
    16'd0:
    data = 39'b0_0000_0_0_0_0_1_01_00_00_00_00000_0000000000000101;

    // LOADI R1,1
    16'd1:
    data = 39'b0_0000_0_0_0_0_1_01_01_00_00_00000_0000000000000001;

    // LOADI R3,1
    16'd2:
    data = 39'b0_0000_0_0_0_0_1_01_11_00_00_00000_0000000000000001;

    // LOOP:
    // MUL R1,R1,R0
    16'd3:
    data = 39'b0_0000_0_1_1_1_1_00_01_00_01_00011_0000000000000000;

    // SUB R0,R0,R3
    16'd4:
    data = 39'b0_0000_0_0_0_1_1_00_00_11_00_00010_0000000000000000;

    // JE END
    16'd5:
    data = 39'b0_0010_1_0_0_0_0_00_00_00_00_00000_0000000000000111;

    // JMP LOOP
    16'd6:
    data = 39'b0_0001_1_0_0_0_0_00_00_00_00_00000_0000000000000011;

    // END:
    // HALT
    16'd7:
    data = 39'b1_0000_0_0_0_0_0_00_00_00_00_00000_0000000000000000;

    default:
    data = 39'd0;



    endcase

end

endmodule
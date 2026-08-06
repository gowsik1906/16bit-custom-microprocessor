`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:23:39
// Design Name: 
// Module Name: alu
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
module alu(
    input  [15:0] A,
    input  [15:0] B,
    input  [4:0]  ALUOp,

    output reg [15:0] Result,
    output reg [15:0] HO,
    output reg [15:0] LO,
    output reg N,
    output reg Z,
    output reg C,
    output reg V
);

reg [16:0] temp;
reg [31:0] mul_res;

always @(*)
begin
    Result = 16'd0;
    N = 0;
    Z = 0;
    C = 0;
    V = 0;
    
    
    HO     = 16'd0;
    LO     = 16'd0;

    case(ALUOp)

        5'b00000: // MOV
        begin
            Result = A;
        end

        5'b00001: // ADD
        begin
            temp   = A + B;
            Result = temp[15:0];
            C      = temp[16];

            V = (~(A[15]^B[15])) &
                (A[15]^Result[15]);
        end

        5'b00010: // SUB
        begin
            temp   = A - B;
            Result = temp[15:0];
            C      = temp[16];

            V = (A[15]^B[15]) &
                (A[15]^Result[15]);
        end
        
        5'b00011: // MUL
        begin
             mul_res = A * B;
             HO = mul_res[31:16];
             LO = mul_res[15:0];
             Result = mul_res[15:0];
        end
 

        5'b00100: // DIV
        begin
            if(B != 0)
                Result = A / B;
            else
                Result = 16'd0;
        end

        5'b00101: Result = A & B;      // AND
        5'b00110: Result = ~(A & B);   // NAND
        5'b00111: Result = A | B;      // OR
        5'b01000: Result = ~(A | B);   // NOR
        5'b01001: Result = A ^ B;      // XOR
        5'b01010: Result = ~(A ^ B);   // XNOR
        5'b01011: Result = ~A;         // NOT
        5'b01100: Result = A << 1;     // SHL
        5'b01101: Result = A >> 1;     // SHR
        5'b01110: Result = 16'd0;      // CLR

        default:
            Result = 16'd0;

    endcase

    Z = (Result == 16'd0);
    N = Result[15];

end

endmodule

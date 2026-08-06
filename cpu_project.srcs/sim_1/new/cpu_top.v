`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.08.2026 12:51:10
// Design Name: 
// Module Name: cpu_top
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
module cpu_top(

    input clk,
    input rst

);

// PC
wire [15:0] pc_out;

// ROM
wire [38:0] instruction;

// Control Signals
wire halt;
wire [3:0] jump_type;
wire pc_load;
wire lo_load;
wire hi_load;
wire status_load;
wire reg_write;
wire [1:0] write_data_sel;
wire [1:0] dest_sel;
wire [1:0] srca_sel;
wire [1:0] srcb_sel;
wire [4:0] alu_op;
wire [15:0] immediate;

// Register File
wire [15:0] rs1_data;
wire [15:0] rs2_data;

// ALU
wire [15:0] alu_result;
wire N,Z,C,V;

// HI / LO
wire [15:0] hi_out;
wire [15:0] lo_out;
wire [15:0] write_back_data;
wire pc_jump;
/////////////////////////////////////////////////
// Instantiate PC
/////////////////////////////////////////////////

pc_r PC(
    .clk(clk),
    .rst(rst),
    .pc_load(pc_jump),
    .pc_in(immediate),   // temporary
    .pc_out(pc_out)
);

/////////////////////////////////////////////////
// ROM
/////////////////////////////////////////////////

rom_code ROM(
    .addr(pc_out),
    .data(instruction)
);

/////////////////////////////////////////////////
// Control Unit
/////////////////////////////////////////////////

control_unit CU(
    .instruction(instruction),

    .halt(halt),
    .jump_type(jump_type),

    .pc_load(pc_load),
    .lo_load(lo_load),
    .hi_load(hi_load),
    .status_load(status_load),

    .reg_write(reg_write),

    .write_data_sel(write_data_sel),

    .dest_sel(dest_sel),
    .srcb_sel(srcb_sel),
    .srca_sel(srca_sel),

    .alu_op(alu_op),
    .immediate(immediate)
);

/////////////////////////////////////////////////
// Register File
/////////////////////////////////////////////////

register_file RF(
    .clk(clk),
    .rst(rst),

    .rs1_sel(srca_sel),
    .rs2_sel(srcb_sel),

    .rd_sel(dest_sel),

    .write_data(write_back_data), // temporary
    .reg_write(reg_write),

    .rs1_data(rs1_data),
    .rs2_data(rs2_data)
);

/////////////////////////////////////////////////
// ALU
/////////////////////////////////////////////////

alu ALU(
    .A(rs1_data),
    .B(rs2_data),
    .ALUOp(alu_op),

    .Result(alu_result),

    .N(N),
    .Z(Z),
    .C(C),
    .V(V)
);

/////////////////////////////////////////////////
// Status Register
/////////////////////////////////////////////////

status_register SR(
    .clk(clk),
    .rst(rst),

    .status_load(status_load),

    .N_in(N),
    .Z_in(Z),
    .C_in(C),
    .V_in(V)

    // outputs optional
);

/////////////////////////////////////////////////
// HI Register
/////////////////////////////////////////////////

hi_register HI(
    .clk(clk),
    .rst(rst),
    .hi_load(hi_load),
    .hi_in(16'd0), // connect later
    .hi_out(hi_out)
);

/////////////////////////////////////////////////
// LO Register
/////////////////////////////////////////////////

lo_register LO(
    .clk(clk),
    .rst(rst),
    .lo_load(lo_load),
    .lo_in(alu_result),
    .lo_out(lo_out)
);

/////////////////////////////////////////////////
   //write back mux
/////////////////////////////////////////////////

assign write_back_data =
    (write_data_sel == 2'b00) ? alu_result :
    (write_data_sel == 2'b01) ? immediate :
    (write_data_sel == 2'b10) ? lo_out :
                                hi_out;
                                
assign pc_jump =
    (jump_type == 4'b0001) ? 1'b1        : // JMP
    (jump_type == 4'b0010) ? Z           : // JE
    (jump_type == 4'b0011) ? ~Z          : // JNE
    (jump_type == 4'b0100) ? ~(N ^ V)    : // JGE
    (jump_type == 4'b0101) ? ((N ^ V)|Z) : // JLE
     1'b0;

endmodule
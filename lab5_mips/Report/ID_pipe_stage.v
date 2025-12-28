`timescale 1ns / 1ps


module ID_pipe_stage (
    input clk,
    reset,
    input [9:0] pc_plus4,
    input [31:0] instr,
    input mem_wb_reg_write,
    input [4:0] mem_wb_write_reg_addr,
    input [31:0] mem_wb_write_back_data,
    input Data_Hazard,
    input Control_Hazard,
    output [31:0] reg1,
    reg2,
    output [31:0] imm_value,
    output [9:0] branch_address,
    output [9:0] jump_address,
    output branch_taken,
    output [4:0] destination_reg,
    output mem_to_reg,
    output [1:0] alu_op,
    output mem_read,
    output mem_write,
    output alu_src,
    output reg_write,
    output jump
);

  /* Control Block */
  // Signals
  wire mem_to_reg_r;
  wire [1:0] alu_op_r;
  wire mem_read_r;
  wire mem_write_r;
  wire alu_src_r;
  wire reg_write_r;
  wire reg_dst;
  wire branch;

  // MUX on output signals
  wire hazard = !Data_Hazard | Control_Hazard;
  wire [6:0] ctrl_out = {mem_to_reg_r, alu_op_r, mem_read_r, mem_write_r, alu_src_r, reg_write_r};
  wire [6:0] ctrl_pass_through = !hazard ? ctrl_out : 7'b0;
  assign {mem_to_reg, alu_op, mem_read, mem_write, alu_src, reg_write} = ctrl_pass_through;

  control ctrl (
      .reset(reset),
      .opcode(instr[31:26]),
      .reg_dst(reg_dst),
      .mem_to_reg(mem_to_reg_r),
      .alu_op(alu_op_r),
      .mem_read(mem_read_r),
      .mem_write(mem_write_r),
      .alu_src(alu_src_r),
      .reg_write(reg_write_r),
      .branch(branch),
      .jump(jump)
  );

  /* Jump Address */
  assign jump_address = {6'b0, instr[25:0]} << 2;

  /* Sign Extended Immediate Value */
  sign_extend sign_ext (
      .sign_ex_in (instr[15:0]),
      .sign_ex_out(imm_value)
  );
  assign branch_address  = pc_plus4 + (imm_value[9:0] << 2);

  /* Destination Register Address */
  assign destination_reg = reg_dst ? instr[15:11] : instr[20:16];

  /* Register File */
  register_file reg_file (
      .clk(clk),
      .reset(reset),
      .reg_write_en(mem_wb_reg_write),
      .reg_write_dest(mem_wb_write_reg_addr),
      .reg_write_data(mem_wb_write_back_data),
      .reg_read_addr_1(instr[25:21]),
      .reg_read_addr_2(instr[20:16]),
      .reg_read_data_1(reg1),
      .reg_read_data_2(reg2)
  );

  wire regs_eq;
  assign regs_eq = ((reg1 ^ reg2) == 32'b0) ? 1'b1 : 1'b0;
  assign branch_taken = (regs_eq && branch) ? 1'b1 : 1'b0;

endmodule

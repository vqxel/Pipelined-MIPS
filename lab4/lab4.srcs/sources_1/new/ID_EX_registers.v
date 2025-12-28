`timescale 1ns / 1ps

module ID_EX_registers (
    input clk,
    reset,
    input [31:0] if_id_instr,
    input [31:0] reg1,
    input [31:0] reg2,
    input [31:0] imm_value,
    input [4:0] destination_reg,
    input mem_to_reg,
    input [1:0] alu_op,
    input mem_read,
    input mem_write,
    input alu_src,
    input reg_write,
    output [31:0] id_ex_instr,
    output [31:0] id_ex_reg1,
    output [31:0] id_ex_reg2,
    output [31:0] id_ex_imm_value,
    output [4:0] id_ex_destination_reg,
    output id_ex_mem_to_reg,
    output [1:0] id_ex_alu_op,
    output id_ex_mem_read,
    output id_ex_mem_write,
    output id_ex_alu_src,
    output id_ex_reg_write
);

  pipe_reg #(
      .WIDTH(32)
  ) instr_reg (
      .clk(clk),
      .reset(reset),
      .d(if_id_instr),
      .q(id_ex_instr)
  );

  pipe_reg #(
      .WIDTH(32)
  ) reg1_reg (
      .clk(clk),
      .reset(reset),
      .d(reg1),
      .q(id_ex_reg1)
  );

  pipe_reg #(
      .WIDTH(32)
  ) reg2_reg (
      .clk(clk),
      .reset(reset),
      .d(reg2),
      .q(id_ex_reg2)
  );

  pipe_reg #(
      .WIDTH(32)
  ) imm_reg (
      .clk(clk),
      .reset(reset),
      .d(imm_value),
      .q(id_ex_imm_value)
  );

  pipe_reg #(
      .WIDTH(5)
  ) dest_reg (
      .clk(clk),
      .reset(reset),
      .d(destination_reg),
      .q(id_ex_destination_reg)
  );

  pipe_reg #(
      .WIDTH(1)
  ) mem_to_reg_reg (
      .clk(clk),
      .reset(reset),
      .d(mem_to_reg),
      .q(id_ex_mem_to_reg)
  );

  pipe_reg #(
      .WIDTH(2)
  ) alu_op_reg (
      .clk(clk),
      .reset(reset),
      .d(alu_op),
      .q(id_ex_alu_op)
  );

  pipe_reg #(
      .WIDTH(1)
  ) mem_read_reg (
      .clk(clk),
      .reset(reset),
      .d(mem_read),
      .q(id_ex_mem_read)
  );

  pipe_reg #(
      .WIDTH(1)
  ) mem_write_reg (
      .clk(clk),
      .reset(reset),
      .d(mem_write),
      .q(id_ex_mem_write)
  );

  pipe_reg #(
      .WIDTH(1)
  ) alu_src_reg (
      .clk(clk),
      .reset(reset),
      .d(alu_src),
      .q(id_ex_alu_src)
  );

  pipe_reg #(
      .WIDTH(1)
  ) reg_write_reg (
      .clk(clk),
      .reset(reset),
      .d(reg_write),
      .q(id_ex_reg_write)
  );

endmodule

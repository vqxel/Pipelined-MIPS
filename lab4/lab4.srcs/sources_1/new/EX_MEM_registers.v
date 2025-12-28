`timescale 1ns / 1ps

module EX_MEM_registers (
    input clk,
    reset,
    input [31:0] id_ex_instr,
    input [4:0] id_ex_destination_reg,
    input [31:0] alu_result,
    input [31:0] alu_in2_out,
    input id_ex_mem_to_reg,
    input id_ex_mem_read,
    input id_ex_mem_write,
    input id_ex_reg_write,
    output [31:0] ex_mem_instr,
    output [4:0] ex_mem_destination_reg,
    output [31:0] ex_mem_alu_result,
    output [31:0] ex_mem_alu_in2_out,
    output ex_mem_mem_to_reg,
    output ex_mem_mem_read,
    output ex_mem_mem_write,
    output ex_mem_reg_write
);

  // Instruction Register
  pipe_reg #(
      .WIDTH(32)
  ) instr_reg (
      .clk(clk),
      .reset(reset),
      .d(id_ex_instr),
      .q(ex_mem_instr)
  );

  // Destination Register Address
  pipe_reg #(
      .WIDTH(5)
  ) dest_reg (
      .clk(clk),
      .reset(reset),
      .d(id_ex_destination_reg),
      .q(ex_mem_destination_reg)
  );

  // ALU Result
  pipe_reg #(
      .WIDTH(32)
  ) alu_res_reg (
      .clk(clk),
      .reset(reset),
      .d(alu_result),
      .q(ex_mem_alu_result)
  );

  // ALU Input 2 Out (Data for Memory Write)
  pipe_reg #(
      .WIDTH(32)
  ) alu_in2_reg (
      .clk(clk),
      .reset(reset),
      .d(alu_in2_out),
      .q(ex_mem_alu_in2_out)
  );

  // Control Signal: MemToReg
  pipe_reg #(
      .WIDTH(1)
  ) mem_to_reg_reg (
      .clk(clk),
      .reset(reset),
      .d(id_ex_mem_to_reg),
      .q(ex_mem_mem_to_reg)
  );

  // Control Signal: MemRead
  pipe_reg #(
      .WIDTH(1)
  ) mem_read_reg (
      .clk(clk),
      .reset(reset),
      .d(id_ex_mem_read),
      .q(ex_mem_mem_read)
  );

  // Control Signal: MemWrite
  pipe_reg #(
      .WIDTH(1)
  ) mem_write_reg (
      .clk(clk),
      .reset(reset),
      .d(id_ex_mem_write),
      .q(ex_mem_mem_write)
  );

  // Control Signal: RegWrite
  pipe_reg #(
      .WIDTH(1)
  ) reg_write_reg (
      .clk(clk),
      .reset(reset),
      .d(id_ex_reg_write),
      .q(ex_mem_reg_write)
  );

endmodule

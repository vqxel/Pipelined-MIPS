`timescale 1ns / 1ps

module MEM_WB_registers (
    input clk, reset,
    input [31:0] ex_mem_alu_result,
    input [31:0] mem_read_data,
    input ex_mem_mem_to_reg,
    input ex_mem_reg_write,
    input [4:0] ex_mem_destination_reg,
    output [31:0] mem_wb_alu_result,
    output [31:0] mem_wb_mem_read_data,
    output mem_wb_mem_to_reg,
    output mem_wb_reg_write,
    output [4:0] mem_wb_destination_reg
);

  pipe_reg #(
      .WIDTH(32)
  ) alu_result_reg (
      .clk(clk),
      .reset(reset),
      .d(ex_mem_alu_result),
      .q(mem_wb_alu_result)
  );

  pipe_reg #(
      .WIDTH(32)
  ) mem_read_data_reg (
      .clk(clk),
      .reset(reset),
      .d(mem_read_data),
      .q(mem_wb_mem_read_data)
  );

  pipe_reg #(
      .WIDTH(1)
  ) mem_to_reg_reg (
      .clk(clk),
      .reset(reset),
      .d(ex_mem_mem_to_reg),
      .q(mem_wb_mem_to_reg)
  );

  pipe_reg #(
      .WIDTH(1)
  ) reg_write_reg (
      .clk(clk),
      .reset(reset),
      .d(ex_mem_reg_write),
      .q(mem_wb_reg_write)
  );

  pipe_reg #(
      .WIDTH(5)
  ) dest_reg (
      .clk(clk),
      .reset(reset),
      .d(ex_mem_destination_reg),
      .q(mem_wb_destination_reg)
  );

endmodule

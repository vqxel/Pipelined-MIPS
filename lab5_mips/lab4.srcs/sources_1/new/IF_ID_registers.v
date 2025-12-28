`timescale 1ns / 1ps

module IF_ID_registers (
    input clk,
    reset,
    input en,
    flush,
    input [9:0] pc_plus4,
    input [31:0] instr,
    output [9:0] if_id_pc_plus4,
    output [31:0] if_id_instr
);
  pipe_reg_en #(
      .WIDTH(10)
  ) pc4 (
      .clk(clk),
      .reset(reset),
      .en(en),
      .flush(flush),
      .d(pc_plus4),
      .q(if_id_pc_plus4)
  );
  pipe_reg_en #(
      .WIDTH(32)
  ) inst (
      .clk(clk),
      .reset(reset),
      .en(en),
      .flush(flush),
      .d(instr),
      .q(if_id_instr)
  );
endmodule


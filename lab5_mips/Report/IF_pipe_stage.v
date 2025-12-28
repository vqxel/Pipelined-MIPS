`timescale 1ns / 1ps


module IF_pipe_stage (
    input clk,
    reset,
    input en,
    input [9:0] branch_address,
    input [9:0] jump_address,
    input branch_taken,
    input jump,
    output [9:0] pc_plus4,
    output [31:0] instr
);

  reg [9:0] pc;

  assign pc_plus4 = pc + 4;

  instruction_mem inst_mem (
      .read_addr(pc),
      .data(instr)
  );

  always @(posedge clk or posedge reset) begin
    if (reset) begin
      pc <= 10'b0;
    end else if (en) begin
      if (branch_taken) pc <= branch_address;
      else if (jump) pc <= jump_address;
      else pc <= pc_plus4;
    end
  end

endmodule

`timescale 1ns / 1ps

module EX_pipe_stage (
    input [31:0] id_ex_instr,
    input [31:0] reg1,
    reg2,
    input [31:0] id_ex_imm_value,
    input [31:0] ex_mem_alu_result,
    input [31:0] mem_wb_write_back_result,
    input id_ex_alu_src,
    input [1:0] id_ex_alu_op,
    input [1:0] Forward_A,
    Forward_B,
    output [31:0] alu_in2_out,
    output [31:0] alu_result
);

  /* ALU IO */
  wire [31:0] alu_in1;
  wire [31:0] alu_in2;

  assign alu_in1 = (Forward_A[1] == 1'b1) ?
    ex_mem_alu_result : ((Forward_A[0] == 1'b1) ? mem_wb_write_back_result : reg1);
  assign alu_in2_out = (Forward_B[1] == 1'b1) ?
    ex_mem_alu_result : ((Forward_B[0] == 1'b1) ? mem_wb_write_back_result : reg2);

  assign alu_in2 = (id_ex_alu_src == 1'b1) ? id_ex_imm_value : alu_in2_out;

  /* ALU Control */
  wire [3:0] alu_control;
  ALUControl ctrl (
      .ALUOp(id_ex_alu_op),
      .Function(id_ex_instr[5:0]),
      .ALU_Control(alu_control)
  );

  /* ALU */
  ALU alu (
      .a(alu_in1),
      .b(alu_in2),
      .alu_control(alu_control),
      .alu_result(alu_result)
  );

endmodule

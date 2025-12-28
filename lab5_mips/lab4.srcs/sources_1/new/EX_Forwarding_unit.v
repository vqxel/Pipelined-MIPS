`timescale 1ns / 1ps


module EX_Forwarding_unit (
    input ex_mem_reg_write,
    input [4:0] ex_mem_write_reg_addr,
    input [4:0] id_ex_instr_rs,
    input [4:0] id_ex_instr_rt,
    input mem_wb_reg_write,
    input [4:0] mem_wb_write_reg_addr,
    output reg [1:0] Forward_A,
    output reg [1:0] Forward_B
);

  reg prev_writing;
  reg two_prev_writing;

  always @(*) begin
    Forward_A = 2'b00;
    Forward_B = 2'b00;

    /*
    * Condition 1 A/B:
    * If LAST instruction is writing to nonzero register
    * AND
    * If THIS instruction is reading from THAT SAME nonzero register
    * THEN:
    * Use that register's output directly for input A/B
    */
    /*
    * Condition 2 A/B:
    * Same as Condition 1, but for the second to last instruction
    */
    prev_writing = ex_mem_reg_write == 1'b1 && ex_mem_write_reg_addr != 5'b0;
    two_prev_writing = mem_wb_reg_write == 1'b1 && mem_wb_write_reg_addr != 5'b0;

    // Condition 1
    if (prev_writing && ((ex_mem_write_reg_addr ^ id_ex_instr_rs) == 5'b0)) Forward_A = 2'b10;
    else if (two_prev_writing && ((mem_wb_write_reg_addr ^ id_ex_instr_rs) == 5'b0))
      Forward_A = 2'b01;

    // Condition 1
    if (prev_writing && ((ex_mem_write_reg_addr ^ id_ex_instr_rt) == 5'b0)) Forward_B = 2'b10;
    else if (two_prev_writing && ((mem_wb_write_reg_addr ^ id_ex_instr_rt) == 5'b0))
      Forward_B = 2'b01;

  end

endmodule

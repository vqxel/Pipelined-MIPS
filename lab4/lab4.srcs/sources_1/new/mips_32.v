`timescale 1ns / 1ps


module mips_32 (
    input clk,
    reset,
    output [31:0] result
);
  // define all the wires here. You need to define more wires than the ones you did in Lab2
  /* IF -> ID */
  wire [ 9:0] if_o_pc_plus4;
  wire [31:0] if_o_instr;

  wire [ 9:0] if_r_pc_plus4;
  wire [31:0] if_r_instr;

  /* ID -> EX */
  wire [31:0] id_o_reg1, id_o_reg2;
  wire [31:0] id_o_imm_value;
  wire [9:0] id_o_branch_address;
  wire [9:0] id_o_jump_address;
  wire id_o_branch_taken;
  wire [4:0] id_o_destination_reg;
  wire id_o_mem_to_reg;
  wire [1:0] id_o_alu_op;
  wire id_o_mem_read;
  wire id_o_mem_write;
  wire id_o_alu_src;
  wire id_o_reg_write;
  wire id_o_jump;

  wire [31:0] id_r_instr;
  wire [31:0] id_r_reg1;
  wire [31:0] id_r_reg2;
  wire [31:0] id_r_imm_value;
  wire [4:0] id_r_destination_reg;
  wire id_r_mem_to_reg;
  wire [1:0] id_r_alu_op;
  wire id_r_mem_read;
  wire id_r_mem_write;
  wire id_r_alu_src;
  wire id_r_reg_write;
  /* EX -> MEM */
  wire [1:0] ex_o_forward_a;
  wire [1:0] ex_o_forward_b;
  wire [31:0] ex_o_alu_in2_out;
  wire [31:0] ex_o_alu_result;
  wire [31:0] ex_r_instr;
  wire [4:0] ex_r_destination_reg;
  wire [31:0] ex_r_alu_result;
  wire [31:0] ex_r_alu_in2_out;
  wire ex_r_mem_to_reg;
  wire ex_r_mem_read;
  wire ex_r_mem_write;
  wire ex_r_reg_write;
  /* MEM -> WB */
  wire [31:0] mem_o_read_data;

  wire [31:0] mem_r_alu_result;
  wire [31:0] mem_r_mem_read_data;
  wire mem_r_mem_to_reg;
  wire mem_r_reg_write;
  wire [4:0] mem_r_destination_reg;

  /* WB */
  wire [31:0] wb_data;

  /* Hazard Detection */
  wire data_hazard;
  wire flush;
  // Build the pipeline as indicated in the lab manual

  ///////////////////////////// Instruction Fetch    
  // Complete your code here      
  IF_pipe_stage IF_unit (
      .clk(clk),
      .reset(reset),
      .en(data_hazard),
      .branch_address(id_o_branch_address),
      .jump_address(id_o_jump_address),
      .branch_taken(id_o_branch_taken),
      .jump(id_o_jump),
      .pc_plus4(if_o_pc_plus4),
      .instr(if_o_instr)
  );
  ///////////////////////////// IF/ID registers
  // Complete your code here

  IF_ID_registers if_id_reg (
      .clk(clk),
      .reset(reset),
      .en(data_hazard),
      .flush(flush),
      .pc_plus4(if_o_pc_plus4),
      .instr(if_o_instr),
      .if_id_pc_plus4(if_r_pc_plus4),
      .if_id_instr(if_r_instr)
  );
  ///////////////////////////// Instruction Decode 
  // Complete your code here

  ID_pipe_stage instruction_decode (
      .clk(clk),
      .reset(reset),
      .pc_plus4(if_r_pc_plus4),
      .instr(if_r_instr),
      .mem_wb_reg_write(mem_r_reg_write),
      .mem_wb_write_reg_addr(mem_r_destination_reg),
      .mem_wb_write_back_data(wb_data),
      .Data_Hazard(data_hazard),
      .Control_Hazard(flush),
      .reg1(id_o_reg1),
      .reg2(id_o_reg2),
      .imm_value(id_o_imm_value),
      .branch_address(id_o_branch_address),
      .jump_address(id_o_jump_address),
      .branch_taken(id_o_branch_taken),
      .destination_reg(id_o_destination_reg),
      .mem_to_reg(id_o_mem_to_reg),
      .alu_op(id_o_alu_op),
      .mem_read(id_o_mem_read),
      .mem_write(id_o_mem_write),
      .alu_src(id_o_alu_src),
      .reg_write(id_o_reg_write),
      .jump(id_o_jump)  // What's other jump
  );
  ///////////////////////////// ID/EX registers 
  // Complete your code here
  ID_EX_registers id_ex_reg (
      .clk(clk),
      .reset(reset),
      .if_id_instr(if_r_instr),
      .reg1(id_o_reg1),
      .reg2(id_o_reg2),
      .imm_value(id_o_imm_value),
      .destination_reg(id_o_destination_reg),
      .mem_to_reg(id_o_mem_to_reg),
      .alu_op(id_o_alu_op),
      .mem_read(id_o_mem_read),
      .mem_write(id_o_mem_write),
      .alu_src(id_o_alu_src),
      .reg_write(id_o_reg_write),
      .id_ex_instr(id_r_instr),
      .id_ex_reg1(id_r_reg1),
      .id_ex_reg2(id_r_reg2),
      .id_ex_imm_value(id_r_imm_value),
      .id_ex_destination_reg(id_r_destination_reg),
      .id_ex_mem_to_reg(id_r_mem_to_reg),
      .id_ex_alu_op(id_r_alu_op),
      .id_ex_mem_read(id_r_mem_read),
      .id_ex_mem_write(id_r_mem_write),
      .id_ex_alu_src(id_r_alu_src),
      .id_ex_reg_write(id_r_reg_write)
  );
  ///////////////////////////// Hazard_detection unit
  // Complete your code here    
  Hazard_detection hazard_detection (
      .id_ex_mem_read(id_r_mem_read),
      .id_ex_destination_reg(id_r_destination_reg),
      .if_id_rs(if_r_instr[25:21]),
      .if_id_rt(if_r_instr[20:16]),
      .branch_taken(id_o_branch_taken),
      .jump(id_o_jump),
      .Data_Hazard(data_hazard),
      .IF_Flush(flush)
  );
  ///////////////////////////// Execution    
  // Complete your code here
  EX_pipe_stage execution (
      .id_ex_instr(id_r_instr),
      .reg1(id_r_reg1),
      .reg2(id_r_reg2),
      .id_ex_imm_value(id_r_imm_value),
      .ex_mem_alu_result(ex_r_alu_result),
      .mem_wb_write_back_result(wb_data),
      .id_ex_alu_src(id_r_alu_src),
      .id_ex_alu_op(id_r_alu_op),
      .Forward_A(ex_o_forward_a),
      .Forward_B(ex_o_forward_b),
      .alu_in2_out(ex_o_alu_in2_out),
      .alu_result(ex_o_alu_result)
  );

  ///////////////////////////// Forwarding unit
  // Complete your code here 
  EX_Forwarding_unit forwarding_unit (
      .ex_mem_reg_write(ex_r_reg_write),
      .ex_mem_write_reg_addr(ex_r_destination_reg),
      .id_ex_instr_rs(id_r_instr[25:21]),
      .id_ex_instr_rt(id_r_instr[20:16]),
      .mem_wb_reg_write(mem_r_reg_write),
      .mem_wb_write_reg_addr(mem_r_destination_reg),
      .Forward_A(ex_o_forward_a),
      .Forward_B(ex_o_forward_b)
  );

  ///////////////////////////// EX/MEM registers
  // Complete your code here 
  EX_MEM_registers ex_mem_reg (
      .clk(clk),
      .reset(reset),
      .id_ex_instr(id_r_instr),
      .id_ex_destination_reg(id_r_destination_reg),
      .alu_result(ex_o_alu_result),
      .alu_in2_out(ex_o_alu_in2_out),
      .id_ex_mem_to_reg(id_r_mem_to_reg),
      .id_ex_mem_read(id_r_mem_read),
      .id_ex_mem_write(id_r_mem_write),
      .id_ex_reg_write(id_r_reg_write),
      .ex_mem_instr(ex_r_instr),
      .ex_mem_destination_reg(ex_r_destination_reg),
      .ex_mem_alu_result(ex_r_alu_result),
      .ex_mem_alu_in2_out(ex_r_alu_in2_out),
      .ex_mem_mem_to_reg(ex_r_mem_to_reg),
      .ex_mem_mem_read(ex_r_mem_read),
      .ex_mem_mem_write(ex_r_mem_write),
      .ex_mem_reg_write(ex_r_reg_write)
  );

  ///////////////////////////// memory    
  // Complete your code here
  data_memory data_mem (
      .clk(clk),
      .mem_access_addr(ex_r_alu_result),
      .mem_write_data(ex_r_alu_in2_out),
      .mem_write_en(ex_r_mem_write),
      .mem_read_en(ex_r_mem_read),
      .mem_read_data(mem_o_read_data)
  );

  ///////////////////////////// MEM/WB registers  
  // Complete your code here
  MEM_WB_registers mem_wb_reg (
      .clk(clk),
      .reset(reset),
      .ex_mem_alu_result(ex_r_alu_result),
      .mem_read_data(mem_o_read_data),
      .ex_mem_mem_to_reg(ex_r_mem_to_reg),
      .ex_mem_reg_write(ex_r_reg_write),
      .ex_mem_destination_reg(ex_r_destination_reg),
      .mem_wb_alu_result(mem_r_alu_result),
      .mem_wb_mem_read_data(mem_r_mem_read_data),
      .mem_wb_mem_to_reg(mem_r_mem_to_reg),
      .mem_wb_reg_write(mem_r_reg_write),
      .mem_wb_destination_reg(mem_r_destination_reg)
  );

  ///////////////////////////// writeback    
  // Complete your code here
  mux2 #(
      .mux_width(32)
  ) write_back_mux (
      .a  (mem_r_alu_result),
      .b  (mem_r_mem_read_data),
      .sel(mem_r_mem_to_reg),
      .y  (wb_data)
  );

  assign result = wb_data;

endmodule

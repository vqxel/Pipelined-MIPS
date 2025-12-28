`timescale 1ns / 1ps

`define ADD     4'b0000     // ALU_Out = A + B
`define SUB     4'b0001     // ALU_Out = A - B
`define MUL     4'b0010     // ALU_Out = A * B
`define DIV     4'b0011     // ALU_Out = A / B
`define SHL1    4'b0100     // ALU_Out = A << 1
`define SHR1    4'b0101     // ALU_Out = A >> 1
`define ROTL1   4'b0110     // ALU_Out = A rotated left by 1
`define ROTR1   4'b0111     // ALU_Out = A rotated right by 1
`define AND     4'b1000     // ALU_Out = A and B
`define OR      4'b1001     // ALU_Out = A or B
`define XOR     4'b1010     // ALU_Out = A xor B
`define NOR     4'b1011     // ALU_Out = A nor B
`define NAND    4'b1100     // ALU_Out = A nand B
`define XNOR    4'b1101     // ALU_Out = A xnor B
`define G_CMP  4'b1110     // ALU_Out = 1 if A >= B else 0
`define EQ_CMP  4'b1111     // ALU_Out = 1 if A = B else 0

module tb_alu(

    );
    reg [3:0] A,B;
    reg [3:0] ALU_Sel;
    wire [3:0] ALU_Out;
    wire carry;
    
    reg success;
    
    alu_fixed ALU (.A(A), .B(B), .ALU_Sel(ALU_Sel), .ALU_Out(ALU_Out), .CarryOut(carry));
    
    task validate_op;
        input [3:0] ALU_Op;
        
        reg [4:0] exp;
        
        integer A_CYC, B_CYC;
    
        begin
            ALU_Sel = ALU_Op;
            // Cycle through all 256 possible input combinations
            for (A_CYC = 0; A_CYC < 16; A_CYC = A_CYC + 1) begin
                A = A_CYC;
                for (B_CYC = 0; B_CYC < 16; B_CYC = B_CYC + 1) begin
                   B = B_CYC;
                   
                   // Identify correct output depending on input operation
                   case (ALU_Op)
                    `ADD    : exp = {1'b0, A} + {1'b0, B}; 
                    `SUB    : exp = {1'b0, A} - {1'b0, B};
                    `MUL    : exp = A * B;
                    `DIV    : begin
                        // Catch divide by 0 errors
                        if (B == 0) exp = {5{1'bx}};
                        else exp = A / B;
                     end
                    `SHL1   : exp = A << 1;
                    `SHR1   : exp = A >> 1;
                    `ROTL1  : exp = {1'b0, A[2:0], A[3]};
                    `ROTR1  : exp = {1'b0, A[0], A[3:1]};
                    `AND    : exp = A && B;
                    `OR     : exp = A || B;
                    `XOR    : exp = A ^ B;
                    `NOR    : exp = ~(A || B);
                    `NAND   : exp = ~(A && B);
                    `XNOR   : exp = ~(A ^ B);
                    `G_CMP : exp = (A > B) ? 4'b0001 : 4'b0000;
                    `EQ_CMP : exp = (A == B) ? 4'b0001 : 4'b0000;
                    default : begin
                        $error("Invalid ALU_Op %h passed in", ALU_Op);
                        exp = 0;
                    end
                   endcase
                   #1; // Wait a short time-interval to ensure propogation
                   
                   // Check if the ALU output matches the expected output
                   if (ALU_Op == `ADD || ALU_Op == `SUB || ALU_Op == `MUL || ALU_Op == `DIV || ALU_Op == `SHL1) begin
                    success = {carry, ALU_Out} === exp;
                   end
                   else begin
                    success = exp[3:0] === ALU_Out;
                   end
                   #9;
                end
            end
        end
    endtask
    
    initial begin     
        success = 0;
        
        // Run a simulation for each operation across its entire input-domain
        validate_op(.ALU_Op(`ADD));
        validate_op(.ALU_Op(`MUL));
        validate_op(.ALU_Op(`SHL1));
        validate_op(.ALU_Op(`ROTR1));
        validate_op(.ALU_Op(`AND));
        validate_op(.ALU_Op(`G_CMP));
        
        // Extra testing operations for debugging
        validate_op(.ALU_Op(`SUB));
        validate_op(.ALU_Op(`DIV));
        validate_op(.ALU_Op(`SHR1));
        validate_op(.ALU_Op(`ROTL1));
        validate_op(.ALU_Op(`OR));
        validate_op(.ALU_Op(`XOR));
        validate_op(.ALU_Op(`NOR));
        validate_op(.ALU_Op(`NAND));
        validate_op(.ALU_Op(`XNOR));
        validate_op(.ALU_Op(`EQ_CMP));
    end
endmodule
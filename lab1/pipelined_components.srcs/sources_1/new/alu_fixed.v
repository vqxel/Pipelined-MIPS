`timescale 1ns / 1ps

module alu_fixed (
    input [3:0] A,B, // ALU 4- bit Inputs
    input [3:0] ALU_Sel ,// ALU Selection
    output [3:0] ALU_Out , // ALU 4- bit Output
    output CarryOut // Carry Out Flag
);
    reg [3:0] ALU_Result ; // FIX: 4 bits instead of 8
    reg Cout;
    wire [4:0] tmp ;
    assign ALU_Out = ALU_Result ; // ALU out
    // Carryout flag
    assign CarryOut = Cout;
    always @ (*)
    begin
        Cout = 1'b0;
        case (ALU_Sel)
            4'b0000 : // Addition
                {Cout, ALU_Result} = {1'b0 ,A} + {1'b0 ,B};
            4'b0001 : begin // Subtraction
                Cout = B > A ? 1'b1 : 1'b0;
                ALU_Result = A - 1'b0;
            end
            4'b0010 : // Multiplication
                {Cout, ALU_Result} = A * B; // FIX: Replace ** w/ *, incorporate carry out
            4'b0011 : // Division
                {Cout, ALU_Result} = A / B; // FIX: Incorporate carry out
            4'b0100 : begin // Logical shift left
                Cout = A[3];
                ALU_Result = A << 1; // FIX: Replace <= w/ <<
            end
            4'b0101 : // Logical shift right
                ALU_Result = A >> 1;
            4'b0110 : // Rotate left
                ALU_Result = {A[2:0], A[3]};
            4'b0111 : // Rotate right
                ALU_Result = {A[0], A[3:1]}; // FIX: Replace A[3] w/ A[0]
            4'b1000 : // Logical and
                ALU_Result = A && B;
            4'b1001 : // Logical or
                ALU_Result = A || B;
            4'b1010 : // Bitwise xor
                ALU_Result = A ^ B;
            4'b1011 : // Logical nor
                ALU_Result = ~(A || B);
            4'b1100 : // Logical nand
                ALU_Result = ~(A && B);
            4'b1101 : // Bitwise xnor
                ALU_Result = ~(A ^ B);
            4'b1110 : // Greater comparison
                ALU_Result = (A > B) ? 4'b1 : 4'b0; // FIX: Ternary operator was backwards
            4'b1111 : // Equal comparison
                ALU_Result = (A == B) ? 4'b1 : 4'b0;
            default :
                ALU_Result = A + B;
        endcase
    end
endmodule

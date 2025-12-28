`timescale 1ns / 1ps

module dff_PC(
        input clk, d, preset, clear,
        output reg q
    );
    
    always @(posedge clk or posedge preset or posedge clear) begin
        if (clear) begin
            q <= 1'b0;
        end
        else if (preset) begin
            q <= 1'b1;
        end
        else begin
            q <= d;
        end
    end
endmodule

`timescale 1ns / 1ps

module dff_SR(
        input clk, d, set, reset,
        output reg q
    );
    
    always @(posedge clk) begin
        if (reset) begin
            q <= 1'b0;
        end
        else if (set) begin
            q <= 1'b1;
        end
        else begin
            q <= d;
        end
    end
endmodule

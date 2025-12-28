`timescale 1ns / 1ps


module tb_dff_PC(

    );
    
    reg clk, d, preset, clear;
    wire q;
    
    dff_PC dff (.clk(clk), .d(d), .preset(preset), .clear(clear), .q(q));
    
    initial begin
        clk = 0;
    end
    
    always begin
        #10
        clk = ~clk;
    end
    
    initial begin
        #1;
        
        // Initialize values and set stored value to 1
        d = 1;
        preset = 0; // Active high
        clear = 0;
        #20;
        
        // Reset stored value (should be instant)
        clear = 1;
        #20;
        
        // Set value (should be instant)
        clear = 0;
        preset = 1;
        #20;
        
        // Test updating stored value to 0
        preset = 0;
        #1
        d = 0;
        #10;
    end
endmodule

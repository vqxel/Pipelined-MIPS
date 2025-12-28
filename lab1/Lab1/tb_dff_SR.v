`timescale 1ns / 1ps


module tb_dff_SR(

    );
    
    reg clk, d, set, reset;
    wire q;
    
    dff_SR dff (.clk(clk), .d(d), .set(set), .reset(reset), .q(q));
    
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
        set = 0; // Active high
        reset = 0;
        #20;
        
        // Reset stored value
        reset = 1;
        #20;
        
        // Set value
        reset = 0;
        set = 1;
        #20;
                
        // Test setting both values at the same time
        reset = 1;
        #20;
        
        // Test updating stored value to 1
        set = 0;
        reset = 0;
        d = 1;
        #20;
    end
endmodule

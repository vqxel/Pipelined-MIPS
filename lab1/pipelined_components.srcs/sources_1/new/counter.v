module ctr8 (
    output reg [7:0] counter,
    output reg carryout,
    input [7:0] data, 
    input load, 
    input clk, 
    input reset
);

always @(posedge clk or negedge reset)
begin
    if (!reset) begin
        {carryout, counter} <= 9'b0;
    end
    else if (load) begin
        {carryout, counter} <= data;
    end
    else begin
        {carryout, counter} <= counter + 1'b1;
    end
end

endmodule
module swap_design(
    input clk,
    input start,
    input [7:0] a_in,
    input [7:0] b_in,
    output reg [7:0] a_out,
    output reg [7:0] b_out
);

always @(posedge clk)
begin
    if(start)
    begin
        a_out <= a_in;
        b_out <= b_in;
    end
    else
    begin
        a_out <= b_out; //non_blocking
        b_out <= a_out;
    end
end

endmodule

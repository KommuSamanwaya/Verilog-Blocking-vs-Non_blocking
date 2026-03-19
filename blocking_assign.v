module swap_design(
    input clk,
    input start,
    input [7:0] a_in,
    input [7:0] b_in,
    output reg [7:0] a_out,
    output reg [7:0] b_out
);

reg [7:0] temp;

always @(posedge clk)
begin
    if(start)
    begin
        a_out <= a_in;
        b_out <= b_in;
    end
    else
    begin
        temp = b_out;   // blocking assignment
        b_out = a_out;
        a_out = temp;
    end
end
endmodule

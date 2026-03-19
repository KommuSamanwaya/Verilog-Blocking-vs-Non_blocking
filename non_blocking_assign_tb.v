`timescale 1ns/1ps

module swap_non_blocking_tb;

reg clk;
reg start;
reg [7:0] a_in, b_in;

wire [7:0] a_out, b_out;

swap_design dut(
    .clk(clk),
    .start(start),
    .a_in(a_in),
    .b_in(b_in),
    .a_out(a_out),
    .b_out(b_out)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("swap.vcd");
    $dumpvars(0);

    start = 1;
    a_in = 7;
    b_in = 4;

    #10 start = 0;

    #30 $finish;
end

initial begin
    $monitor("Time=%0d ns a_out=%0d b_out=%0d",$time/1000,a_out,b_out);
end

endmodule
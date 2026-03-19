module swap_blocking_tb;

reg clk;
reg start;
reg [7:0] a_in;
reg [7:0] b_in;

wire [7:0] a_out;
wire [7:0] b_out;

swap_design dut(
    .clk(clk),
    .start(start),
    .a_in(a_in),
    .b_in(b_in),
    .a_out(a_out),
    .b_out(b_out)
);


// Clock generation
initial
clk = 0;

always #5 clk = ~clk;


// Stimulus
initial
begin

$dumpfile("swap_wave.vcd");
$dumpvars(0, swap_blocking_tb);

start = 1;
a_in = 8'd4;
b_in = 8'd7;

#10 start = 0;   // trigger swap

#20;

$finish;

end

initial
begin
$monitor("Time=%0d ns a_out=%0d b_out=%0d",$time/1000,a_out,b_out);
end
endmodule

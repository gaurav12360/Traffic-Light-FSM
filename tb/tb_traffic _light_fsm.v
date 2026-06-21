`timescale 1ns/1ps

module tb;

reg clk;
reg rst;

wire red;
wire yellow;
wire green;

traffic_light dut(
    .clk(clk),
    .rst(rst),
    .red(red),
    .yellow(yellow),
    .green(green)
);

always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;

    #20 rst = 0;

    #300;

    $finish;

end

endmodule
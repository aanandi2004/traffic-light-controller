module clk_divider_tb;

reg clk;
reg rst;
wire enable;

clk_divider #(
    .clk_freq(8)
) clk1 (
    .clk(clk),
    .rst(rst),
    .enable(enable)
);

// 50 MHz Clock (20 ns period)
initial clk = 0;
always #10 clk = ~clk;

// Dump waveform
initial begin
    $dumpfile("clk_divider_tb.vcd");
    $dumpvars(0, clk_divider_tb);

    $monitor("Time=%0t | clk=%b rst=%b enable=%b",
             $time, clk, rst, enable);
end

// Reset stimulus
initial begin
    rst = 0;
    #20;
    rst = 1;

    // Run long enough to observe enable pulse
    #200;

    $finish;
end

endmodule
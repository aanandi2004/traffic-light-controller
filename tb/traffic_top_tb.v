module traffic_top_tb;

reg clk;
reg rst;

wire ns_red;
wire ns_yellow;
wire ns_green;

wire ew_red;
wire ew_yellow;
wire ew_green;

// DUT Instantiation
traffic_top dut (
    .clk(clk),
    .rst(rst),
    .ns_red(ns_red),
    .ns_yellow(ns_yellow),
    .ns_green(ns_green),
    .ew_red(ew_red),
    .ew_yellow(ew_yellow),
    .ew_green(ew_green)
);

// 50 MHz Clock (20 ns Period)
initial
    clk = 0;

always #10 clk = ~clk;

// Waveform Dump & Monitor
initial begin
    $dumpfile("traffic_top_tb.vcd");
    $dumpvars(0, traffic_top_tb);

    $monitor("Time=%0t | rst=%b | NS(R=%b Y=%b G=%b) | EW(R=%b Y=%b G=%b)",
             $time, rst,
             ns_red, ns_yellow, ns_green,
             ew_red, ew_yellow, ew_green);
end

// Test Stimulus
initial begin
    rst = 0;          // Apply reset
    #20;
    rst = 1;          // Release reset

    // Allow enough time for the clock divider
    // to generate enable pulses and the FSM
    // to cycle through all states.
    #700;

    $finish;
end

endmodule




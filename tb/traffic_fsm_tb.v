module traffic_tb;

reg clk;
reg rst;
reg enable;

wire ns_red;
wire ns_yellow;
wire ns_green;
wire ew_red;
wire ew_yellow;
wire ew_green;

// DUT Instantiation
traffic traffic1(
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .ns_red(ns_red),
    .ns_yellow(ns_yellow),
    .ns_green(ns_green),
    .ew_red(ew_red),
    .ew_yellow(ew_yellow),
    .ew_green(ew_green)
);

// 50 MHz Clock (20 ns period)
initial
    clk = 0;

always #10 clk = ~clk;

// Waveform dump
initial begin
    $dumpfile("traffic_tb.vcd");
    $dumpvars(0, traffic_tb);

    $monitor("Time=%0t | clk=%b rst=%b enable=%b | NS(R=%b Y=%b G=%b) EW(R=%b Y=%b G=%b)",
              $time, clk, rst, enable,
              ns_red, ns_yellow, ns_green,
              ew_red, ew_yellow, ew_green);
end

// Test Stimulus
initial begin
    rst = 0;
    enable = 0;

    #20;
    rst = 1;          // Release reset

    #20;
    enable = 1;       // Allow FSM to advance

    #200;             // Observe all state transitions

    $finish;
end

endmodule
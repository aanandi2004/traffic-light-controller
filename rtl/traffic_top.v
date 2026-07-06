//The top module contains no logic.Its job is only to connect modules.

module traffic_top(
    input clk,rst,
    output ns_red,ns_yellow,ns_green,
    output ew_red,ew_yellow,ew_green
);
wire enable;

clk_divider #(
    .clk_freq(8)
)u_clk_divider (
    .clk(clk),
    .rst(rst),
    .enable(enable)
);
traffic u_traffic(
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

endmodule
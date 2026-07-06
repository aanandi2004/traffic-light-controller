module clk_divider #(
    parameter clk_freq = 50000000,
    parameter tick_freq = 1 //no use here just generic way of writing 
)(
    input clk,rst,
    output reg enable
);

localparam COUNT_MAX = clk_freq -1;

reg [$clog2(COUNT_MAX + 1) - 1: 0] counter;

always @(posedge clk or negedge rst)
begin
if(!rst) begin
    enable <= 0;
    counter <= 0;
    end
else if(counter == COUNT_MAX) begin
    enable <= 1;
    counter <= 0;
    end
else begin
    enable <= 0 ;
    counter <= counter + 1;
    end
end
endmodule 
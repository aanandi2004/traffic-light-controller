module traffic(
    input clk,rst , enable,
    output reg ns_red,ns_yellow,ns_green,
    output reg ew_red,ew_yellow,ew_green
);

    localparam S0 = 3'b000;
    localparam S1 = 3'b001;
    localparam S2 = 3'b010;
    localparam S3 = 3'b011;
    localparam S4 = 3'b100;
    // 101,110,111 -> default case will handle the unused case

    reg [2:0] current_state;
    reg [2:0] next_state;


always @(posedge clk or negedge rst)
begin
if(!rst) begin
    current_state <= S0;
    end
else if(enable) begin
    current_state <= next_state;
    end
end

always @(*)
begin
next_state = current_state; // Default: stay in the same state
case(current_state)
    S0:  next_state = S1;
    S1 : next_state = S2;
    S2: next_state = S3;
    S3: next_state = S4;
    S4: next_state = S0;
    default: next_state = S0;
endcase
end

always @(*)
begin
ns_green =0; ns_red=0; ns_yellow =0;ew_red=0;ew_yellow= 0;ew_green =0;
case(current_state)
    S0 : begin
     ns_red = 0;
     ns_yellow = 0;
     ns_green= 1;
     ew_red = 1;
     ew_yellow = 0;
     ew_green= 0;
      end
    S1 : begin
     ns_red = 0;
     ns_yellow = 1;
     ns_green= 0;
     ew_red = 1;
     ew_yellow = 0;
     ew_green= 0;
    end
    S2 : begin
     ns_red = 1;
     ns_yellow = 0;
     ns_green= 0;
     ew_red = 0;
     ew_yellow = 0;
     ew_green= 1;
    end
    S3 : begin
     ns_red = 1;
     ns_yellow = 0;
     ns_green= 0;
     ew_red = 0;
     ew_yellow = 1;
     ew_green= 0;
    end
    S4 : begin
     ns_red = 1;
     ns_yellow = 0;
     ns_green= 0;
     ew_red = 1;
     ew_yellow = 0;
     ew_green= 0;
    end
    default: begin
    ns_green  = 0;
    ns_red    = 0;
    ns_yellow = 0;
    ew_red    = 0;
    ew_yellow = 0;
    ew_green  = 0;
    end
endcase
end
endmodule
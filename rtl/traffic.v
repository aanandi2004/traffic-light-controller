module traffic(
    input clk,rst ,
    output reg red,yellow,green
    );

    localparam Red = 2'b00;
    localparam Yellow = 2'b01;
    localparam Green = 2'b10;
    // 11 is the unused state(using default for it)

    reg [1:0] current_state;
    reg [1:0] next_state;


always @(posedge clk or negedge rst)
begin
if(!rst) begin
    current_state <= Red;
    end
else begin
    current_state <= next_state;
    end
end

always @(*)
begin
next_state = current_state; // Default: stay in the same state
case(current_state)
    Red:  next_state = Green;
    Green : next_state = Yellow;
    Yellow: next_state = Red;
    default: next_state = Red;
endcase
end

always @(*)
begin
red=0;yellow=0; green=0;
case(current_state)
    Red : begin
     red = 1;
     yellow = 0;
      green= 0;
      end
    Yellow : begin
    red = 0;
    yellow = 1; 
    green= 0;
    end
    Green : begin
    red = 0;
    yellow = 0; 
    green= 1;
    end
    default: red=0;yellow=0; green=0;
endcase
end
endmodule
// counter_60.v
module counter_60(
    input clk_in,
    input reset,
    output reg [5:0] count,
    output reg trigger_next
);
    always @(posedge clk_in or posedge reset) begin
        if (reset) begin
            count <= 0;
            trigger_next <= 0;
        end else if (count == 6'd59) begin
            count <= 0;
            trigger_next <= 1;
        end else begin
            count <= count + 1;
            trigger_next <= 0;
        end
    end
endmodule
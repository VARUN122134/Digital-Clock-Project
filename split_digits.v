// split_digits.v
module split_digits(
    input [5:0] value_in,     // The 0-59 binary input from your counter
    output reg [3:0] tens,    // The left digit (0-5)
    output reg [3:0] ones     // The right digit (0-9)
);

    always @(*) begin
        tens = value_in / 10; 
        ones = value_in % 10; 
    end
endmodule

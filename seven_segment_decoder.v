// seven_segment_decoder.v
module seven_segment_decoder(
    input [3:0] digit,      // A 4-bit input for a single digit (0-9)
    output reg [6:0] seg    // The 7 segments: a, b, c, d, e, f, g
);

    always @(*) begin
        case(digit)
            // 0 means the segment is ON, 1 means OFF (Common Anode)
            4'b0000: seg = 7'b1000000; // 0
            4'b0001: seg = 7'b1111001; // 1
            4'b0010: seg = 7'b0100100; // 2
            4'b0011: seg = 7'b0110000; // 3
            4'b0100: seg = 7'b0011001; // 4
            4'b0101: seg = 7'b0010010; // 5
            4'b0110: seg = 7'b0000010; // 6
            4'b0111: seg = 7'b1111000; // 7
            4'b1000: seg = 7'b0000000; // 8
            4'b1001: seg = 7'b0010000; // 9
            default: seg = 7'b1111111; // All OFF if out of range
        endcase
    end
endmodule
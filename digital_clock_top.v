// digital_clock_top.v
module digital_clock_top(
    input clk_1Hz_sim,  
    input reset,
    
    // Outputs to the 4 physical 7-segment displays
    output [6:0] sec_ones_seg,
    output [6:0] sec_tens_seg,
    output [6:0] min_ones_seg,
    output [6:0] min_tens_seg
);

    // Internal wires to connect the modules together
    wire [5:0] sec_count;
    wire [5:0] min_count;
    wire trigger_min;
    
    wire [3:0] sec_ones_digit, sec_tens_digit;
    wire [3:0] min_ones_digit, min_tens_digit;

    // 1. SECONDS COUNTER
    counter_60 seconds_inst (
        .clk_in(clk_1Hz_sim),
        .reset(reset),
        .count(sec_count),
        .trigger_next(trigger_min) // Fires when seconds hit 59
    );

    // 2. MINUTES COUNTER
    counter_60 minutes_inst (
        .clk_in(trigger_min),      // Driven by the seconds rollover pulse!
        .reset(reset),
        .count(min_count),
        .trigger_next()            // Left blank for now
    );

    // 3. SPLIT SECONDS INTO DIGITS
    split_digits split_sec (
        .value_in(sec_count),
        .tens(sec_tens_digit),
        .ones(sec_ones_digit)
    );

    // 4. SPLIT MINUTES INTO DIGITS
    split_digits split_min (
        .value_in(min_count),
        .tens(min_tens_digit),
        .ones(min_ones_digit)
    );

    // 5. DECODE ALL 4 DIGITS TO 7-SEGMENT SIGNALS
    seven_segment_decoder dec_sec_ones (.digit(sec_ones_digit), .seg(sec_ones_seg));
    seven_segment_decoder dec_sec_tens (.digit(sec_tens_digit), .seg(sec_tens_seg));
    seven_segment_decoder dec_min_ones (.digit(min_ones_digit), .seg(min_ones_seg));
    seven_segment_decoder dec_min_tens (.digit(min_tens_digit), .seg(min_tens_seg));

endmodule
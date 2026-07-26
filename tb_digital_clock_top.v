module tb_digital_clock_top;

    reg clk_1Hz_sim;
    reg reset;

    wire [6:0] sec_ones_seg;
    wire [6:0] sec_tens_seg;
    wire [6:0] min_ones_seg;
    wire [6:0] min_tens_seg;

    digital_clock_top UUT (
        .clk_1Hz_sim(clk_1Hz_sim),
        .reset(reset),
        .sec_ones_seg(sec_ones_seg),
        .sec_tens_seg(sec_tens_seg),
        .min_ones_seg(min_ones_seg),
        .min_tens_seg(min_tens_seg)
    );

    always #5 clk_1Hz_sim = ~clk_1Hz_sim;

    initial begin
        $dumpfile("clock_system.vcd");
        $dumpvars(0, tb_digital_clock_top);

        clk_1Hz_sim = 0;
        reset = 1;
        
        #10 reset = 0;

        // Run for 7000ns to see the minutes tick over
        #7000;
        
        $finish;
    end
endmodule
// tb_counter_60.v
module tb_counter_60;
    reg clk_sim;
    reg reset_sim;
    wire [5:0] count_out;
    wire trigger_out;

    counter_60 UUT (
        .clk_in(clk_sim),
        .reset(reset_sim),
        .count(count_out),
        .trigger_next(trigger_out)
    );

    always #5 clk_sim = ~clk_sim;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_counter_60);

        clk_sim = 0;
        reset_sim = 1; 
        
        #10 reset_sim = 0; 

        // Let it run for 650ns (65 clock cycles) to see it roll over past 59
        #650; 
        
        $finish;
    end
endmodule
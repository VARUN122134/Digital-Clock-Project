#include "Vdigital_clock_top.h" // Your translated hardware
#include "verilated.h"

int main(int argc, char** argv) {
    // 1. "Power on" the virtual chip
    Vdigital_clock_top* my_clock = new Vdigital_clock_top;

    // 2. The Software Clock Loop
    while (true) {
        // Toggle the clock pin HIGH and LOW
        my_clock->clk_1Hz_sim = 1;
        my_clock->eval(); // Update all internal logic gates
        
        my_clock->clk_1Hz_sim = 0;
        my_clock->eval();

        // 3. Read the physical output pins into software variables
        int seconds_tens_signals = my_clock->sec_tens_seg;
        int seconds_ones_signals = my_clock->sec_ones_seg;

        // ... Send these variables to the graphics engine ...
    }
}
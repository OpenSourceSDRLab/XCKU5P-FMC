`timescale 1ns / 1ps
/*------------------------------
Author:   OpenSourceSDRLab
Data:     2025-08-24
Code:     UTF-8
Version:  Vivado 2023.1
Function: V1.0: simulation of key debounce, LED state toggle
-------------------------------*/


module SIM_TB_KEY_LED();

reg sys_clk_p   ;
reg sys_clk_n   ;
reg sys_rst     ;

reg key_in      ;

/* Initialise system clock and reset */
initial begin
    sys_clk_p = 1'b0;
    sys_clk_n = 1'b1;
    sys_rst   = 1'b0;
    #100
    sys_rst   = 1'b1;
end

/* Generate the 200 MHz clock */
always begin
    sys_clk_p = 1'b0;
    sys_clk_n = 1'b1;
    #2.5;
    sys_clk_p = 1'b1;
    sys_clk_n = 1'b0;
    #2.5;
end

// Generate random contact bounce
task key_bounce(input press);  
    integer i, n, delay;
    begin
        // Random number of bounces (3 to 8)
        n = $urandom_range(3, 8);  
        for (i = 0; i < n; i = i + 1) 
            begin
                key_in = ~key_in;                   // Toggle the level
                delay = $urandom_range(10, 100);    // Random interval (10 to 100 ns)
                #(delay);
            end
        // Settle at the target state
        if (press)
            key_in = 1'b0;  // Pressed -> low
        else
            key_in = 1'b1;  // Released -> high
    end
endtask

// Simulate key presses
initial begin
    key_in = 1'b1;  // Initially released (high)
    #200;
    key_bounce(1'b1);  // Simulate a key press (with random bounce)
    
    #500;
    key_bounce(1'b0);   // Simulate a key release (with random bounce)
    #500;
end

key_led_top key_led_top_u0
(
    .i_sys_clk_p        (sys_clk_p  ),
    .i_sys_clk_n        (sys_clk_n  ),
    .i_sys_rst          (sys_rst    ),

    .i_key              (key_in     ),
    .o_led              ()
);

endmodule

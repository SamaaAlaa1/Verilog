/*
 * Lab 3 Testbench: Testing Flip-Flops
 */

`include "lab3_flipflops.v"

module lab3_tb();
    // Test signals
    reg clk, reset;
    reg D, J, K;
    wire D_Q, JK_Q;
    
    // Clock generation
    always #5 clk = ~clk;
    
    // Instantiate flip-flops
    D_FlipFlop dff(D_Q, D, reset, clk);
    JK_FlipFlop jkff(JK_Q, J, K, reset, clk);
    
    initial begin
        $display("=== Lab 3 Testbench: Flip-Flops ===");
        $display("Time\tclk\treset\tD\tJ\tK\tD_Q\tJK_Q");
        $monitor("%0d\t%b\t%b\t%b\t%b\t%b\t%b\t%b", 
                $time, clk, reset, D, J, K, D_Q, JK_Q);
        
        // Initialize
        clk = 0;
        reset = 1;
        D = 0; J = 0; K = 0;
        
        // Test reset
        #10 reset = 0;
        
        // Test D Flip-Flop
        #10 D = 1;
        #10 D = 0;
        #10 D = 1;
        
        // Test JK Flip-Flop
        #10 J = 1; K = 0;  // Set
        #10 J = 0; K = 1;  // Reset
        #10 J = 1; K = 1;  // Toggle
        #10 J = 0; K = 0;  // Hold
        
        #10 $finish;
    end
endmodule
/*
 * Lab 3: Flip-Flop Modules
 * Contains D Flip-Flop and JK Flip-Flop
 */

// D Flip-Flop with Synchronous Reset
module D_FlipFlop(
    output reg Q,    // Output
    input D,         // Data input
    input reset,     // Reset signal
    input clk        // Clock input
);
    always @(posedge clk) begin // On rising edge of clock
        if (reset) 
            Q <= 0;      // Synchronous reset
        else 
            Q <= D;      // Normal operation
    end
endmodule

//<= Non-blocking assignment
//Used in sequential logic (flip-flops, always @(posedge clk)).


// JK Flip-Flop
// j=0, k=0 => hold
// j=0, k=1 => reset Q=0
// j=1, k=0 => set Q=1
// j=1, k=1 => toggle Q (Q = ~Q)

// JK Flip-Flop with Synchronous Reset
module JK_FlipFlop(
    output reg Q,    // Output
    input J,         // Set input
    input K,         // Clear input  
    input reset,     // Reset signal (synchronous)
    input clk        // Clock input
);
    always @(posedge clk) begin // On rising edge of clock
        if (reset) 
            Q <= 0;                    // Reset condition
        else if (J ^ K)                  // J and K are different (j xor k)
            Q <= J;                    // Q follows J
        else if (J & K)                // J and K are both 1 (j and k)
            Q <= ~Q;                   // Toggle Q
        // When J=0 and K=0, Q remains unchanged
    end
endmodule
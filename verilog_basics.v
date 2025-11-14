`timescale 1ns/1ps
`default_nettype none

// -----------------------------------------------------------------------------
// Modeling types (short summary)
// - Structural: connect modules/gates (like wiring discrete components).
// - Behavioral: use procedural code (always/initial) to describe behavior.
// -----------------------------------------------------------------------------

// -----------------------------------------------------------------------------
// Basic data types (short summary)
// - wire: a net driven by continuous assignments or module outputs. No storage.
// - reg: used for values assigned inside procedural blocks (always/initial).
//        A 'reg' can hold state across simulation time steps when used in sequential blocks.
// -----------------------------------------------------------------------------

//port types => input, output, inout
//data type => wire, reg

// ✔ wire
// No storage
// Used for combinational logic
// Must be driven by assign or module outputs

// ✔ reg
// Can hold a value
// Used when assigning inside an always block
// Required for sequential logic (flip-flops)
// primitive gates can also be used, e.g., 'and (y, a, b);'

// -----------------------------------------------------------------------------
// 1) Continuous (structural/combinational) example: two-input AND gate
//    - Uses 'wire' signals and a continuous 'assign' expression.
//    - Synthesizable and maps directly to combinational hardware.
// -----------------------------------------------------------------------------
module and_gate (
    input  wire a,    // inputs are nets (wire)
    input  wire b,
    output wire y     // outputs driven by continuous assignments are wires
);
    // Continuous assignment drives the net 'y' with the bitwise AND of a and b.
    assign y = a & b;
    // Equivalent primitive gate instantiation:
    // and (y, a, b);
endmodule

// -----------------------------------------------------------------------------
// 2) Behavioral combinational example: parameterized 2:1 multiplexer
//    - Shows use of 'always @(*)' for purely combinational logic.
//    - 'out' is declared as reg because it's written in the always block.
//    - Use blocking assignment (=) in combinational always blocks.
// -----------------------------------------------------------------------------
module light_switch(
    input  wire switch,  // input: 0=off, 1=on
    output reg  light    // output: light state (0=off, 1=on)
);

    // Combinational behavior
    always @(*) begin
        if (switch)
            light = 1;   // turn the light on
        else
            light = 0;   // turn the light off
    end

endmodule

// -----------------------------------------------------------------------------
// - Use 'assign' for simple combinational wiring (nets/wire).
// - Use 'always @(*)' for combinational processes that require branching/loops.
// - Use 'reg' for signals assigned inside 'always' or 'initial' blocks.
// - Keep sequential examples (flip-flops, counters) in the lab files — not here.
// -----------------------------------------------------------------------------

`default_nettype wire

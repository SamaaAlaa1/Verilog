`timescale 1ns/1ps
`default_nettype none

//bottom-up design approach

// Half adder
module half_adder(output sum, output carry, input a, input b);
    xor(sum, a, b);
    and(carry, a, b);
endmodule

// Full adder built from two half adders (structural)
module full_adder(output sum, output carry, input x, input y, input z);
    wire s1, c1, c2;
    half_adder h1(s1, c1, x, y);
    half_adder h2(sum, c2, s1, z);
    or(carry, c1, c2);
endmodule
`default_nettype wire

// common/alu_32_modules.v
`timescale 1ns/1ps
`default_nettype none

module and_32(output [31:0] Out, input [31:0] A, input [31:0] B);
    assign Out = A & B;
endmodule

module or_32(output [31:0] Out, input [31:0] A, input [31:0] B);
    assign Out = A | B;
endmodule

module xor_32(output [31:0] Out, input [31:0] A, input [31:0] B);
    assign Out = A ^ B;
endmodule

module nor_32(output [31:0] Out, input [31:0] A, input [31:0] B);
    assign Out = ~(A | B);
endmodule

module adder_32(output [31:0] Sum, input [31:0] A, input [31:0] B, input C);
    assign Sum = A + B + C;
endmodule

`default_nettype wire

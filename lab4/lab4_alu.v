/*
 * Lab 4: 32-bit MIPS ALU
 * Main ALU module that uses common operation modules
 */

`include "../common/alu_32_modules.v"
module MIPS_ALU_32(
    output reg [31:0] Result,  // 32-bit result
    output Zero,               // Zero flag
    input [31:0] A,            // 32-bit input A
    input [31:0] B,            // 32-bit input B
    input [3:0] AluOp          // 4-bit operation code 
);
    // Internal wires
    wire [31:0] B_in;
    wire [31:0] add_res, and_res, or_res, xor_res, nor_res, slt_res;
    
    // Select B or ~B based on AluOp[1]
    // If AluOp[1] is 1, perform subtraction (B_in = ~B) 
    assign B_in = (AluOp[1]) ? ~B : B; //act as mux
    
    // Instantiate operation modules
    //A - B = A + B’ + 1 
    adder_32 adder(add_res, A, B_in, AluOp[1]);
    and_32 and_gate(and_res, A, B);
    or_32 or_gate(or_res, A, B);
    xor_32 xor_gate(xor_res, A, B);
    nor_32 nor_gate(nor_res, A, B);
    
    // SLT operation (set on less than)
    // SLT = 1 if A < B, else 0
    //add_res[31] is the sign bit of A - B  , if A < B , A - B < 0 , sign bit = 1
    //{31 zeros, 1} 
    assign slt_res = {31'b0, add_res[31]};  // Zero extend sign bit
    
    // Operation selection
    always @(*) begin
        case (AluOp)
            4'b0000: Result = add_res;  // ADD
            4'b0010: Result = add_res;  // SUB
            4'b0100: Result = and_res;  // AND
            4'b0101: Result = or_res;   // OR
            4'b0110: Result = xor_res;  // XOR
            4'b0111: Result = nor_res;  // NOR
            4'b1010: Result = slt_res;  // SLT
            default: Result = 0; //don't care
        endcase
    end
    
    // Zero flag
    assign Zero = (Result == 0); 
endmodule
/*
 * Lab 4 Testbench: Basic ALU Testing
 */

`include "lab4_alu.v"

module lab4_tb();
    reg [31:0] A, B;
    reg [3:0] AluOp;
    wire [31:0] Result;
    wire Zero;
    
    MIPS_ALU_32 alu(Result, Zero, A, B, AluOp);
    
    initial begin
        $display("=== Lab 4 Testbench: Basic ALU ===");
        $display("Time\tAluOp\tA\tB\tResult\tZero");
        $monitor("%0d\t%b\t%d\t%d\t%d\t%b", $time, AluOp, A, B, Result, Zero);
        
        // Test ADD
        A = 10; B = 5; AluOp = 4'b0000; #10;
        
        // Test SUB
        A = 10; B = 5; AluOp = 4'b0010; #10;
        A = 5; B = 10; AluOp = 4'b0010; #10;
        
        // Test AND
        A = 32'hF0F0F0F0; B = 32'h0F0F0F0F; AluOp = 4'b0100; #10;
        
        // Test OR
        AluOp = 4'b0101; #10;
        
        // Test XOR
        AluOp = 4'b0110; #10;
        
        // Test NOR
        AluOp = 4'b0111; #10;
        
        // Test SLT
        A = 5; B = 10; AluOp = 4'b1010; #10;
        A = 10; B = 5; AluOp = 4'b1010; #10;
        
        // Test Zero flag
        A = 10; B = 10; AluOp = 4'b0010; #10;
        
        $finish;
    end
endmodule
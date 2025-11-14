/*
 * Lab 5: Advanced Self-Checking Testbenches with Tasks
 */

`include "../lab4/lab4_alu.v"

// Testbench 1: Basic ALU Testbench
module MIPS_ALU_32_tb();
    reg [31:0] A, B;
    reg [3:0] AluOp;
    wire [31:0] Result;
    wire Zero;
    
    MIPS_ALU_32 inst(Result, Zero, A, B, AluOp);
    
    initial begin
        $display("=== Lab 5 Testbench 1: ALU with Monitoring ===");
        $monitor("Time=%0t | AluOp=%b | A=%d | B=%d | Result=%d | Zero=%b", 
                 $time, AluOp, A, B, Result, Zero);
        
        // Test various operations
        A = 10; B = 5; AluOp = 4'b0000; #10;
        A = 10; B = 5; AluOp = 4'b0010; #10;
        A = 5; B = 10; AluOp = 4'b0010; #10;
        A = 32'hF0F0F0F0; B = 32'h0F0F0F0F; AluOp = 4'b0100; #10;
        AluOp = 4'b0101; #10;
        AluOp = 4'b0110; #10;
        AluOp = 4'b0111; #10;
        A = 5; B = 10; AluOp = 4'b1010; #10;
        A = 10; B = 5; AluOp = 4'b1010; #10;
        A = -5; B = 2; AluOp = 4'b1010; #10;
        A = 10; B = 10; AluOp = 4'b0010; #10;
        
        $finish;
    end
endmodule

// Testbench 2: Self-Checking ALU Testbench with Tasks
module tb_ALU_selfcheck();
    reg [31:0] A, B;
    reg [3:0] ALUOp;
    wire [31:0] Result;
    wire Zero;
    
    integer pass_count = 0;
    integer fail_count = 0;
    integer total = 0;
    reg [31:0] expected;
    reg exp_zero;
    
    MIPS_ALU_32 inst(.Result(Result), .Zero(Zero), .A(A), .B(B), .AluOp(ALUOp));
    
    // Task for automated testing
    task check;
        input [3:0] op;
        input [31:0] a, b, exp;
        input expZ;
        begin
            ALUOp = op; A = a; B = b;
            #5;
            
            total = total + 1;
            
            if (Result === exp && Zero === expZ) begin
                pass_count = pass_count + 1;
            end
            else begin
                fail_count = fail_count + 1;
                $display("✗ FAIL @ time=%0t | ALUOp=%b | A=%d | B=%d | Got=%d | Exp=%d | Zero=%b (Exp %b)",
                        $time, ALUOp, A, B, Result, exp, Zero, expZ);
            end
        end
    endtask
    
    initial begin
        $display("=== Lab 5 Testbench 2: Self-Checking ALU ===");
        
        // Test cases
        check(4'b0000, 10, 5, 15, 0);
        check(4'b0000, 0, 0, 0, 1);
        check(4'b0010, 10, 5, 5, 0);
        check(4'b0010, 5, 10, -5, 0);
        check(4'b0010, 10, 10, 0, 1);
        check(4'b0100, 32'hF0F0F0F0, 32'h0F0F0F0F, 32'h00000000, 1);
        check(4'b0101, 32'hF0F0F0F0, 32'h0F0F0F0F, 32'hFFFFFFFF, 0);
        check(4'b0110, 32'hAAAA5555, 32'hFFFF0000, 32'h55555555, 0);
        check(4'b0111, 32'hFFFFFFFF, 32'h00000000, 32'h00000000, 1);
        check(4'b0111, 32'h00000000, 32'h00000000, 32'hFFFFFFFF, 0);
        check(4'b1010, 5, 10, 1, 0);
        check(4'b1010, 10, 5, 0, 1);
        check(4'b1010, -5, 2, 1, 0);
        
        // Summary
        $display("---");
        $display("✔ Tests Completed: %0d total | %0d passed | %0d failed", 
                 total, pass_count, fail_count);
        
        if (fail_count == 0)
            $display("✔ All ALU tests passed successfully!");
        else
            $display("🔴 Some tests failed! Please review details above.");
        
        $finish;
    end
endmodule
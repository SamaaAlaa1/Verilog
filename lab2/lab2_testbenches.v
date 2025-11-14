/*
 * Lab 2: Testbenches for Full Adder
 * Contains two testbench approaches
 */

`include "../common/adders.v"

// Testbench 1: Basic Monitoring Testbench
module full_adder_test_1();
    reg a, b, c;
    wire sum, carry;
    
    full_adder f(sum, carry, a, b, c);
    
    initial begin
        $display("=== Lab 2 Testbench 1: Basic Monitoring ===");
        $monitor($time, " a=%b, b=%b, c=%b, carry=%b, sum=%b", a, b, c, carry, sum);
        
        // Test all input combinations
        a=0; b=0; c=0; #10;
        a=0; b=0; c=1; #10;
        a=0; b=1; c=0; #10;
        a=0; b=1; c=1; #10;
        a=1; b=0; c=0; #10;
        a=1; b=0; c=1; #10;
        a=1; b=1; c=0; #10;
        a=1; b=1; c=1; #10;
        
        $finish;
    end
endmodule

// Testbench 2: Self-Checking Testbench with Loops
module full_adder_test_2();
    reg a, b, c;
    reg [2:0] input_val;
    reg [1:0] expected_output;
    wire sum, carry;
    integer i;
    
    full_adder f(sum, carry, a, b, c);
    
    initial begin
        $display("=== Lab 2 Testbench 2: Self-Checking ===");
        input_val = 0;
        
        for(i = 0; i < 8; i = i + 1) begin
            a = input_val[2];
            b = input_val[1]; 
            c = input_val[0];
            #10;
            
            expected_output = a + b + c;
            
            if (sum != expected_output[0] || carry != expected_output[1])
                $display("✗ FAIL: Input %b, Expected: sum=%b carry=%b, Got: sum=%b carry=%b",
                        input_val, expected_output[0], expected_output[1], sum, carry);
            else
                $display("✓ PASS: Input %b", input_val);
                
            input_val = input_val + 1;
        end
        
        $finish;
    end
endmodule
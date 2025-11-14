/*
 * Lab 1 Testbench: Basic testing of half and full adders
 */

`include "../common/adders.v"

module lab1_tb();
    // Test signals for half adder
    reg ha_a, ha_b;
    wire ha_sum, ha_carry;
    
    // Test signals for full adder  
    reg fa_x, fa_y, fa_z;
    wire fa_sum, fa_carry;
    
    // Instantiate half adder
    half_adder ha(ha_sum, ha_carry, ha_a, ha_b);
    
    // Instantiate full adder
    full_adder fa(fa_sum, fa_carry, fa_x, fa_y, fa_z);

    initial begin
        $display("=== Lab 1 Testbench: Half and Full Adders ===");
        $display("Time\tHA: a b | sum carry\tFA: x y z | sum carry");
        $monitor("%0d\t     %b %b |  %b    %b\t      %b %b %b |  %b    %b", 
                $time, ha_a, ha_b, ha_sum, ha_carry, 
                fa_x, fa_y, fa_z, fa_sum, fa_carry);
        
        // Test half adder
        ha_a = 0; ha_b = 0; #10;
        ha_a = 0; ha_b = 1; #10;
        ha_a = 1; ha_b = 0; #10;
        ha_a = 1; ha_b = 1; #10;
        
        // Test full adder
        //#10 means wait for 10 time units
        fa_x = 0; fa_y = 0; fa_z = 0; #10;
        fa_x = 0; fa_y = 0; fa_z = 1; #10;
        fa_x = 0; fa_y = 1; fa_z = 0; #10;
        fa_x = 0; fa_y = 1; fa_z = 1; #10;
        fa_x = 1; fa_y = 0; fa_z = 0; #10;
        fa_x = 1; fa_y = 0; fa_z = 1; #10;
        fa_x = 1; fa_y = 1; fa_z = 0; #10;
        fa_x = 1; fa_y = 1; fa_z = 1; #10;
        
        $finish;
    end
endmodule
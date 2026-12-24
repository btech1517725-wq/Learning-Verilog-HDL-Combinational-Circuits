`timescale 1ns/1ps

module half_adder_tb;
    reg  a, b;
    wire sum, carry;
    integer i, errors;

    half_adder dut (.a(a), .b(b), .sum(sum), .carry(carry));

    initial begin
        errors = 0;
        $display(" a b | sum carry");
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i;
            #10;
            $display(" %b %b |  %b    %b", a, b, sum, carry);
            if ({carry, sum} !== (a + b)) begin
                errors = errors + 1;
                $display("FAIL: a=%b b=%b", a, b);
            end
        end
        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("FAILED: %0d errors", errors);
        $finish;
    end
endmodule

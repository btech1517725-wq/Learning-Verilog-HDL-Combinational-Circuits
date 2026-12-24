`timescale 1ns/1ps

module full_adder_tb;
    reg  a, b, cin;
    wire sum, cout;
    integer i, errors;

    full_adder dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        errors = 0;
        $display(" a b cin | sum cout");
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i;
            #10;
            $display(" %b %b  %b  |  %b    %b", a, b, cin, sum, cout);
            if ({cout, sum} !== (a + b + cin)) begin
                errors = errors + 1;
                $display("FAIL: a=%b b=%b cin=%b", a, b, cin);
            end
        end
        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("FAILED: %0d errors", errors);
        $finish;
    end
endmodule

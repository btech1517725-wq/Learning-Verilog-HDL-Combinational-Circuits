`timescale 1ns/1ps

module logic_gates_tb;
    reg  a, b;
    wire y_and, y_or, y_nand, y_nor, y_xor, y_xnor, y_not;
    integer i, errors;

    logic_gates dut (
        .a(a), .b(b),
        .y_and(y_and), .y_or(y_or),
        .y_nand(y_nand), .y_nor(y_nor),
        .y_xor(y_xor), .y_xnor(y_xnor),
        .y_not(y_not)
    );

    initial begin
        errors = 0;
        $display(" a b | AND OR NAND NOR XOR XNOR NOT");
        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i;
            #10;
            $display(" %b %b |  %b   %b    %b    %b    %b    %b    %b",
                     a, b, y_and, y_or, y_nand, y_nor, y_xor, y_xnor, y_not);
            if (y_and  !== (a & b))  errors = errors + 1;
            if (y_or   !== (a | b))  errors = errors + 1;
            if (y_nand !== ~(a & b)) errors = errors + 1;
            if (y_nor  !== ~(a | b)) errors = errors + 1;
            if (y_xor  !== (a ^ b))  errors = errors + 1;
            if (y_xnor !== ~(a ^ b)) errors = errors + 1;
            if (y_not  !== ~a)       errors = errors + 1;
        end
        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("FAILED: %0d errors", errors);
        $finish;
    end
endmodule

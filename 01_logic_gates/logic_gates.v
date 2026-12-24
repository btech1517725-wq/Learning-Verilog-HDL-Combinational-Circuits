`timescale 1ns/1ps

module logic_gates (
    input  wire a,
    input  wire b,
    output wire y_and,
    output wire y_or,
    output wire y_nand,
    output wire y_nor,
    output wire y_xor,
    output wire y_xnor,
    output wire y_not
);
    // Gate-level modeling
    and  g1 (y_and,  a, b);
    or   g2 (y_or,   a, b);
    nand g3 (y_nand, a, b);
    nor  g4 (y_nor,  a, b);
    xor  g5 (y_xor,  a, b);
    xnor g6 (y_xnor, a, b);
    not  g7 (y_not,  a);
endmodule

module PC_Adder(a,b,c);  // PCPlus4 module

    input [31:0] a,b;
    output [31:0] c;

    assign c = a+b;

    endmodule
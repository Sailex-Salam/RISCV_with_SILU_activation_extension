module ALU(A,B,ALUControl,ALUResult,Zero);

    input [31:0]A,B;
    input [2:0] ALUControl;
    output [31:0] ALUResult;
    output Zero;

    wire [31:0] not_b, a_and_b, a_or_b, Sum, mux_out1, mux_out2;
    wire cout;  // comment this before synthesis



    assign not_b = ~B;
    assign a_and_b = A & B;
    assign a_or_b = A | B;

    assign mux_out1 = (ALUControl[0] == 1'b0) ? B : not_b;
    
    assign {cout,Sum} = A + mux_out1 + ALUControl[0]; // this also

    assign mux_out2 = (ALUControl == 3'b000) ? Sum:
                      (ALUControl == 3'b001) ? Sum:
                      (ALUControl == 3'b010) ? a_and_b:
                      a_or_b;


    assign ALUResult = mux_out2;

    assign Zero = &(~ALUResult);


    endmodule






module alu_decoder(opcode,func3,func7,ALUop, ALUControl);

    input [2:0] func3;
    input [6:0] func7,opcode;
    input [1:0] ALUop;

    output [2:0] ALUControl;

    wire [1:0] concatenation;

    assign concatenation = {opcode[5],func7[5]};

    assign ALUControl = (ALUop == 2'b00) ? 3'b000 :
                        (ALUop == 2'b01) ? 3'b001 :
                        (ALUop == 2'b11) ? 3'b100 :
                        ((ALUop == 2'b10) && (func3 == 3'b000) && (concatenation == 2'b11)) ? 3'b001 :
                        ((ALUop == 2'b10) && (func3 == 3'b110))  ? 3'b011 :
                        ((ALUop == 2'b10) && (func3 == 3'b111))  ? 3'b010 :
                        ((ALUop == 2'b10) && (func3 == 3'b000) && (concatenation != 2'b11)) ? 3'b000 :
                        3'b000;


endmodule



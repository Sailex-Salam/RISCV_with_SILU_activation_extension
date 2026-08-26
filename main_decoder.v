module main_decoder(Zero, opcode, PCSrc, ResultSrc, MemWrite, ALUSrc, ImmSrc, RegWrite, ALUop);

    input Zero;
    input [6:0] opcode;

    output PCSrc, ResultSrc, MemWrite, ALUSrc, RegWrite;
    output [1:0] ImmSrc, ALUop;

    wire Branch;

    //opcode = 0000011 is (load) I type
    //opcode = 0100011 is (store) S type
    //opcode = 0110011 is R type
    //opcode = 1100011 is B type
    //opcode = 0001011   // SILU activation function


    assign RegWrite = ((opcode == 7'b0000011) | 
                       (opcode == 7'b0110011) | 
                       (opcode == 7'b0010011) | 
                       (opcode == 7'b0001011)) ? 1'b1 : 1'b0;
    
    assign ALUSrc = ((opcode == 7'b0000011) | (opcode == 7'b0100011) | (opcode == 7'b0010011)) ? 1'b1 : 1'b0;

    assign MemWrite =  (opcode == 7'b0100011) ? 1'b1 : 1'b0;

    assign ResultSrc = (opcode == 7'b0000011)  ? 1'b1 : 1'b0;

    assign Branch = (opcode == 7'b1100011) ? 1'b1 : 1'b0;

    assign PCSrc = Zero & Branch;

    assign ALUop = (opcode == 7'b0110011) ? 2'b10 : 
                   (opcode == 7'b0001011) ? 2'b11 :   //silu activation function
                   (opcode == 7'b1100011) ? 2'b01: 
                   2'b00;
    
    assign ImmSrc = (opcode == 7'b0100011) ? 2'b01 : 
                    (opcode == 7'b1100011) ? 2'b10 : 
                    2'b00;

endmodule
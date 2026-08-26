`include "alu_decoder.v"
`include "main_decoder.v"


module Control_Unit(Zero,opcode,func3,func7,PCSrc,ResultSrc,MemWrite,ALUSrc,ImmSrc,RegWrite,ALUControl);

    input Zero;
    input [6:0] opcode;

    input [2:0] func3;
    input [6:0] func7;

    output PCSrc, ResultSrc,MemWrite,ALUSrc,RegWrite;
    output [2:0]ALUControl;
    output [1:0] ImmSrc;

    wire [1:0] ALUop;

    main_decoder main_decoder( 
                                .Zero(Zero), 
                                .opcode(opcode), 
                                .PCSrc(PCSrc), 
                                .ResultSrc(ResultSrc), 
                                .MemWrite(MemWrite), 
                                .ALUSrc(ALUSrc), 
                                .ImmSrc(ImmSrc), 
                                .RegWrite(RegWrite), 
                                .ALUop(ALUop)

    );

    alu_decoder alu_decoder(   
                                .opcode(opcode),
                                .func3(func3),
                                .func7(func7),
                                .ALUop(ALUop), 
                                .ALUControl(ALUControl)

    );
endmodule
`include "Program_counter.v"
`include "Instruction_memory.v"
`include "PC_Adder.v"
`include "Register_File.v"
`include "Extend.v"
`include "Control_Unit.v"
`include "mux.v"
`include "alu_selector.v"
`include "Data_memory.v"


module Top_module(clk,rst);

        input clk,rst;

        wire [31:0] PC_wire, PCPlus4_wire, Instr_wire, ImmExt_top, RD1_top, RD2_top, mux_before_out, ALUResult_top, RD_top, mux_after_out;

        wire ResultSrc_top, MemWrite_top, ALUSrc_top, RegWrite_top, Zero_top;
        wire [1:0] ImmSrc_top;
        wire [2:0] ALUControl_top;

        Program_counter PC_top(
            .clk(clk),
            .rst(rst),
            .PC_Next(PCPlus4_wire),
            .PC(PC_wire)
        );


        Instruction_memory Instruction_memory_top(
            .rst(rst),
            .A(PC_wire),
            .RD(Instr_wire)
        );

        PC_Adder PC_Adder_top(
            .a(PC_wire),
            .b(32'd4),
            .c(PCPlus4_wire)
        );


        Register_File Register_File_top(
            .A1(Instr_wire[19:15]),
            .A2(Instr_wire[24:20]),
            .A3(Instr_wire[11:7]),
            .WD3(mux_after_out),
            .WE3(RegWrite_top),
            .clk(clk),
            .rst(rst),
            .RD1(RD1_top),
            .RD2(RD2_top)
        );

        Extend Extend_top(
            .ImmSrc(ImmSrc_top[0]),
            .In(Instr_wire), 
            .ImmExt(ImmExt_top)

        );

        Control_Unit Control_Unit_top(
            .Zero(Zero_top),
            .opcode(Instr_wire[6:0]),
            .func3(Instr_wire[14:12]),
            .func7(Instr_wire[31:25]),
            .PCSrc(),
            .ResultSrc(ResultSrc_top),
            .MemWrite(MemWrite_top),
            .ALUSrc(ALUSrc_top),
            .ImmSrc(ImmSrc_top),
            .RegWrite(RegWrite_top),
            .ALUControl(ALUControl_top)

        );

        mux mux_before_ALU(
            .a(RD2_top),
            .b(ImmExt_top),
            .c(mux_before_out),
            .sel(ALUSrc_top)
        );


        ALU_Selector ALU_top(
            .A(RD1_top),
            .B(mux_before_out),
            .ALUControl(ALUControl_top),
            .ALUResult(ALUResult_top),
            .Zero(Zero_top)
        );

        Data_memory Data_memory_top(
            .A(ALUResult_top),
            .WD(RD2_top),
            .WE(MemWrite_top),
            .clk(clk),
            .rst(rst), 
            .RD(RD_top)
        );

        mux mux_after_ALU(
            .a(ALUResult_top),
            .b(RD_top),
            .c(mux_after_out),
            .sel(ResultSrc_top)
        );

endmodule


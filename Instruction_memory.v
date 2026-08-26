module Instruction_memory(rst,A,RD);

        input rst;
        input [31:0] A;
        output [31:0] RD;

        reg [31:0] Instrc_Mem [1023:0];

        assign RD = (rst) ? {32{1'b0}} : Instrc_Mem[A[31:2]];  // byte addressing mode

        initial begin
            Instrc_Mem[0] = 32'h00408293;    // addi    addi x5, x1, 4
            Instrc_Mem[1] = 32'h00718313;    // addi    addi x6, x3, 7
            Instrc_Mem[2] = 32'h00628133;    // add     add  x2, x5, x6
            Instrc_Mem[3] = 32'h0022A223;    // store to the data memory  sw   x2, 4(x5)
            Instrc_Mem[4] = 32'h00133383;    // load from the data memory  lw   x7, 1(x6)
        end
    endmodule

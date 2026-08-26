module Data_memory(A,WD,WE,clk,rst, RD);

    input clk,rst;
    input WE;
    input [31:0] A,WD;
    output [31:0] RD;

    // create a memory

    reg [31:0] DATA_MEM [1023:0];

    assign RD = (rst == 1'b0) ? DATA_MEM[A] : 32'd0;

    always @(posedge clk) begin
        if(WE)
            DATA_MEM[A] <= WD;
    end

    initial begin
        DATA_MEM[0] = 32'h00000000;
        DATA_MEM[1] = 32'h00000006;
        DATA_MEM[2] = 32'h00000000;
        DATA_MEM[3] = 32'h00000000;
        DATA_MEM[4] = 32'h00000000;
        DATA_MEM[5] = 32'h00000000;
        DATA_MEM[6] = 32'h00000000;
        DATA_MEM[7] = 32'h00000000;
        DATA_MEM[8] = 32'h00000000;
        DATA_MEM[9] = 32'h00000000;
        DATA_MEM[10] = 32'h00000000;
    end

endmodule

// module Data_memory(A,WD,WE,clk,rst,RD);

//     input clk, rst;
//     input WE;
//     input [31:0] A, WD;
//     output [31:0] RD;

//     reg [31:0] DATA_MEM [1023:0];
//     integer i;

//     // Read data
//     assign RD = (rst) ? 32'd0 : DATA_MEM[A[31:2]];

//     // Write + reset
//     always @(posedge clk) begin
//         if (rst) begin
//             for (i = 0; i < 1024; i = i + 1)
//                 DATA_MEM[i] <= 32'd0;
//         end else if (WE) begin
//             DATA_MEM[A[31:2]] <= WD;
//         end
//     end

// endmodule

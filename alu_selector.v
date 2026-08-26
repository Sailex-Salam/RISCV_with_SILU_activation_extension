`include "ALU.v"
`include "ALU2.v"

module ALU_Selector (
    input [31:0] A, B,           // Inputs for ALU1               
    input [2:0] ALUControl,       // Control signal
    output reg [31:0] ALUResult,  // Final output
    output reg Zero               // Zero flag
);

    // Internal signals to capture ALU outputs
    wire [31:0] ALU1_Result;
    wire Zero_ALU1;
    wire [31:0] ALU2_Result;
    
    // Instantiate ALU1
    ALU ALU1 (
        .A(A),
        .B(B),
        .ALUControl(ALUControl),
        .ALUResult(ALU1_Result),
        .Zero(Zero_ALU1)
    );
    
    // Instantiate ALU2
    ALU2 ALU2 (
        .ALUControl(ALUControl),
        .x(A),
        .ALUResult(ALU2_Result)
    );
    
    // Select between ALU1 and ALU2
    always @(*) begin
        if (ALUControl == 3'b100) begin
            ALUResult = ALU2_Result;
            Zero = 1'b0;  // ALU2 doesn't have Zero output, so set to 0
        end
        else begin
            ALUResult = ALU1_Result;
            Zero = Zero_ALU1;
        end
    end

endmodule
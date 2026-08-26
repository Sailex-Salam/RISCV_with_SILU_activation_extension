module Register_File(A1,A2,A3,WD3,WE3,clk,rst,RD1,RD2);

        input clk,rst,WE3;
        input [4:0] A1,A2,A3;
        input [31:0] WD3;

        output [31:0] RD1,RD2;


        reg [31:0] Register [31:0];    // 32bit has 32 addressing location memory

        assign RD1 = (rst) ? {32{1'b0}} : Register[A1];
        assign RD2 = (rst) ? {32{1'b0}} : Register[A2];

        always @(posedge clk) begin      // When we are going to store temporary variable 
                if(WE3)
                    Register[A3] <= WD3;
        end

        initial begin
            Register[1] = 32'h00000000;
            Register[2] = 32'h00000000;  // 4
            Register[3] = 32'h00000000;  // 1
            Register[5] = 32'h00000000;
            Register[6] = 32'h00000000;  // 2
            Register[7] = 32'h00000000;
            Register[8] = 32'h00000000;   // -5
            Register[9] = 32'h00000000;
            Register[10] = 32'h00000000;
            Register[11] = 32'h00000000;
        
        end

    endmodule


    // Initially i need to initialize the Register memory has 0s value in all the address

// module Register_File(
//     input clk, 
//     input rst, 
//     input WE3,
//     input [4:0] A1, 
//     input [4:0] A2, 
//     input [4:0] A3,
//     input [31:0] WD3,
//     output [31:0] RD1, 
//     output [31:0] RD2
// ); 
//     reg [31:0] Register [31:0]; 
//     integer i; 

   

//     // Write + reset (sequential ONLY)
//     always @(posedge clk) begin
//         if (rst) begin
//             for (i = 0; i < 32; i = i + 1)
//                 Register[i] <= 32'd0;
//         end else if (WE3) begin
//             Register[A3] <= WD3;
//         end
//     end


//      // Read ports (combinational)
//     assign RD1 = (rst) ? {32{1'b0}} : Register[A1];
//     assign RD2 = (rst) ? {32{1'b0}} : Register[A2];


// endmodule



// Write + reset logic 
    // always @(posedge clk) begin 
    //     if (rst) begin 
    //         for (i = 0; i < 32; i = i + 1) 
    //             Register[i] <= 32'd0; 
    //     end else if (WE3) begin 
    //         // Register x0 is always zero (RISC-V specification)
    //         if (A3 != 5'b00000) begin
    //             Register[A3] <= WD3;
    //         end
    //     end 
    // end 








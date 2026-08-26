`timescale 1ns/1ps
//`include "Top_module.v"

module Top_module_tb();

    reg clk,rst;

    Top_module uut(
        .clk(clk),
        .rst(rst)
    );

    initial begin
        $dumpfile("silu.vcd");
        $dumpvars(0, Top_module_tb);
    end

    always 
    begin
        clk = ~ clk;
        #5;  
        
    end
    
    initial
        begin
        clk = 1'b0;
        rst <= 1'b1;
        #6;

        rst <=1'b0;
        #100;
        $finish;
    end
endmodule

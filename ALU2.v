module ALU2
(
    ALUControl,  // ALU control
    x,           // Input x
    ALUResult    // Output y
);
    input [2:0] ALUControl;  // ALU control
    input signed [31:0] x;   // Input x
    output reg signed [31:0] ALUResult;  // Output y

    reg signed [31:0] m;            // Q16.16 slope
    reg signed [31:0] c;            // Q16.16 intercept
    reg signed [63:0] mult;         // Q32.32 product

    always @(*) begin
                if      (x < -32'sd355840) begin m = -32'sd1024;  c = -32'sd7168;   end
                else if (x < -32'sd324352) begin m = -32'sd1536;  c = -32'sd9728;   end
                else if (x < -32'sd297472) begin m = -32'sd2048;  c = -32'sd12544;  end
                else if (x < -32'sd271872) begin m = -32'sd2816;  c = -32'sd15616;  end
                else if (x < -32'sd244480) begin m = -32'sd3584;  c = -32'sd19200;  end
                else if (x < -32'sd213760) begin m = -32'sd4608;  c = -32'sd23040;  end
                else if (x < -32'sd173568) begin m = -32'sd5888;  c = -32'sd26880;  end
                else if (x < -32'sd117248) begin m = -32'sd6144;  c = -32'sd27904;  end
                else if (x <  -32'sd91136) begin m = -32'sd3328;  c = -32'sd23040;  end
                else if (x <  -32'sd70656) begin m =  32'sd768;   c = -32'sd17152;  end
                else if (x <  -32'sd54272) begin m =  32'sd5632;  c = -32'sd11776;  end
                else if (x <  -32'sd39936) begin m =  32'sd11008; c = -32'sd7424;   end
                else if (x <  -32'sd28160) begin m =  32'sd16384; c = -32'sd4096;   end
                else if (x <  -32'sd18432) begin m =  32'sd21504; c = -32'sd1792;   end
                else if (x <  -32'sd10496) begin m =  32'sd25600; c =  -32'sd768;   end
                else if (x <   -32'sd4608) begin m =  32'sd28928; c =  -32'sd256;   end
                else if (x <     32'sd768) begin m =  32'sd31744; c =     32'sd0;   end
                else if (x <    32'sd5888) begin m =  32'sd34304; c =     32'sd0;   end
                else if (x <   32'sd12544) begin m =  32'sd37376; c =  -32'sd256;   end
                else if (x <   32'sd22272) begin m =  32'sd41216; c = -32'sd1024;   end
                else if (x <   32'sd36096) begin m =  32'sd46848; c = -32'sd2816;   end
                else if (x <   32'sd55808) begin m =  32'sd54016; c = -32'sd6912;   end
                else if (x <   32'sd86528) begin m =  32'sd62208; c = -32'sd13824;  end
                else if (x <  32'sd180224) begin m =  32'sd70656; c = -32'sd25088;  end
                else                      begin m =  32'sd68608; c = -32'sd19200;  end

            // Q16.16 × Q16.16 = Q32.32
        mult = m * x;

        // Convert back to Q16.16
        ALUResult = (mult >>> 16) + c;
    end

endmodule
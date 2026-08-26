module Extend(ImmSrc,In, ImmExt);

        input ImmSrc;
        input [31:0] In;
        output [31:0] ImmExt;

        assign ImmExt = (ImmSrc == 1'b1) ? {{20{In[31]}}, In[31:25], In[11:7]} :  // if ImmSrc is high then S-type format
                                           {{20{In[31]}}, In[31:20]};             // else I-type format

        endmodule
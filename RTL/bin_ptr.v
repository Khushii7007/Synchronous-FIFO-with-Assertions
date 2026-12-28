`timescale 1ns / 1ps

module bin_ptr(
    input clk,
    input rst,
    input enable,
    output reg [3:0]ptr
    );
    
    always @ (posedge clk or negedge rst)begin
       if(!rst)
         ptr <= 4'b0000;
       else if (enable)
         ptr <= ptr + 1'b1;
       else
         ptr <= ptr;
    end
             
endmodule

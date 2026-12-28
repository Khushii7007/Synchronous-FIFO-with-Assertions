`timescale 1ns / 1ps

module read_ptr(
    input rd_clk,
    input rst,
    input rd_en,
    input empty,
    output reg [3:0]rd_bin,
    output wire [3:0]rd_gray
    );
    
    always @ (posedge rd_clk or posedge rst) begin
       if(rst)
          rd_bin <= 4'b0000;
       else if (rd_en && !empty)
          rd_bin <= rd_bin + 1'b1;
       else
          rd_bin <= rd_bin;
    end
    
    assign rd_gray = rd_bin ^ (rd_bin >> 1);            
endmodule

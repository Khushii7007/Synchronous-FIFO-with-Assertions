`timescale 1ns / 1ps

module full_emp(
   input wr_clk,
   input rd_clk,
   input rst,
   input [3:0]wr_gray_next,
   input [3:0]rd_gray_next,
   input [3:0]wr_gray_sync,
   input [3:0]rd_gray_sync,
   output reg full,
   output reg empty
    );
    
  always @(posedge wr_clk or posedge rst) begin
    if(rst)
       full <= 1'b0;
    else     
       full <= (wr_gray_next == {~rd_gray_sync[3:2],rd_gray_sync[1:0]});
   end
   always @(posedge rd_clk or posedge rst) begin
       if(rst)
          empty <= 1'b1;
       else     
          empty <= (rd_gray_next == wr_gray_sync);
      end 
            
endmodule

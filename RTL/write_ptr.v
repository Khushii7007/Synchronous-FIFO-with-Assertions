`timescale 1ns / 1ps

module write_ptr(
    input wr_clk,
    input rst,
    input wr_en,
    input full,
    output reg [3:0]wr_bin,
    output wire [3:0]wr_gray
    );
    
    always @ (posedge wr_clk or posedge rst) begin
        if(rst)
          wr_bin <= 4'b0000;
        else if (wr_en && !full)
          wr_bin <= wr_bin + 1'b1;
        else
            wr_bin <= wr_bin ;
     end
     
     assign wr_gray = wr_bin ^ (wr_bin >> 1);
              
endmodule

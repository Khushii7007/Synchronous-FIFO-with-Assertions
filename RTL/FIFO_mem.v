`timescale 1ns / 1ps

module FIFO_mem(
    input wr_clk,
    input wr_en,
    input [7:0]wr_data,
    input [2:0]wr_addr,
    input [2:0]rd_addr,
    output reg [7:0]rd_data
    );
    reg [7:0]mem[0:7];
    always @ (posedge wr_clk) begin
      if(wr_en )
         mem[wr_addr] <= wr_data;
    end 
    
    always @(*)begin
      rd_data = mem[rd_addr];
    end      
endmodule

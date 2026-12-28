`timescale 1ns / 1ps

module asyn_FIFO(
    input wr_clk,
    input rd_clk,
    input rst,
    input wr_en,
    input rd_en,
    input [7:0]wr_data,
    output [7:0]rd_data,
    output full,
    output empty
    );
    
    wire [3:0]wr_bin;
    wire [3:0]rd_bin;
    
    wire [3:0]wr_gray;
    wire [3:0]rd_gray;
    
    wire [3:0]wr_gray_sync;
    wire [3:0]rd_gray_sync;
    
    write_ptr wptr(
      .wr_clk(wr_clk),
      .rst(rst),
      .wr_en(wr_en),
      .full(full),
      .wr_bin(wr_bin),
      .wr_gray(wr_gray)
      );
      
    read_ptr rptr(
       .rd_clk(rd_clk),
       .rst(rst),
       .rd_en(rd_en),
       .empty(empty),
       .rd_bin(rd_bin),
       .rd_gray(rd_gray)
       );
       
    sync_FF sync_rptr(
        .clk(wr_clk),
        .rst(rst),
        .data_in(rd_gray),
        .data_out(rd_gray_sync)
        );
        
    sync_FF sync_wptr(
        .clk(rd_clk),
        .rst(rst),
        .data_in(wr_gray),
        .data_out(wr_gray_sync)
        );       
    
    FIFO_mem mem(
        .wr_clk(wr_clk),
        .wr_en(wr_en && !full),
        .wr_data(wr_data),
        .wr_addr(wr_bin[2:0]),
        .rd_addr(rd_bin[2:0]),
        .rd_data(rd_data)
        );
           
     wire [3:0]wr_bin_next;
     wire [3:0]rd_bin_next;
     
     wire [3:0]wr_gray_next;
     wire [3:0]rd_gray_next;
     
     assign wr_bin_next = wr_bin + (wr_en && !full);
     assign rd_bin_next = rd_bin + (rd_en && !empty);
     
     assign wr_gray_next = wr_bin_next ^ (wr_bin_next >> 1);
     assign rd_gray_next = rd_bin_next ^ (rd_bin_next >> 1);
     
     full_emp flags(
          .wr_clk(wr_clk),
          .rd_clk(rd_clk),
          .rst(rst),
          .wr_gray_next(wr_gray_next),
          .rd_gray_next(rd_gray_next),
          .wr_gray_sync(wr_gray_sync),
          .rd_gray_sync(rd_gray_sync), 
          .full(full),
          .empty(empty)
          );      
endmodule

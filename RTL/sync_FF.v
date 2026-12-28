`timescale 1ns / 1ps

module sync_FF(
    input clk,
    input rst,
    input [3:0]data_in,
    output [3:0]data_out
    );
    
    reg [3:0]sync1,sync2;
    
    always @ (posedge clk or posedge rst) begin
       if(rst)begin
         sync1 <= 4'b0000;
         sync2 <= 4'b0000;
       end
       else begin
          sync1 <= data_in;
          sync2 <= sync1;
       end
    end 
    
    assign data_out = sync2;     
endmodule

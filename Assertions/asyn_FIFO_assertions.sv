`timescale 1ns/1ps
module asyn_FIFO_assertions(
    input wire wr_clk,
    input wire rst,
    input wire wr_en,
    input wire full,
    input wire [3:0] wr_bin,

    input wire rd_clk,
    input wire rd_en,
    input wire empty,
    input wire [3:0] rd_bin
);
    reg [3:0] previous_wr_bin;
    reg previous_blocked;

    always @(posedge wr_clk or posedge rst) begin
        if (rst)begin
            previous_wr_bin <= 4'b0000;
            previous_blocked <= 1'b0;
        end    
        else begin
            previous_blocked <= 1'b1;
            if (previous_blocked && (wr_bin != previous_wr_bin))
                $error("ERROR: Write pointer changed while FIFO was FULL!");

            previous_wr_bin <= wr_bin;
            previous_blocked <= full && wr_en;
        end
    end

      reg [3:0] previous_rd_bin;
      reg previous_read_blocked;

   always @(posedge rd_clk or posedge rst) begin
    if (rst) begin
        previous_rd_bin <= 4'b0000;
        previous_read_blocked <= 1'b0;
    end
    else begin
        if (previous_read_blocked &&
            (rd_bin != previous_rd_bin))
            $error("ERROR: Read pointer changed while FIFO was EMPTY!");

        previous_rd_bin <= rd_bin;
        previous_read_blocked <= empty && rd_en;
    end
end
   always @(posedge rst) begin
      #1;
      if (wr_bin !== 4'b0000)
         $error("RESET ERROR: Write pointer not zero!");

      if (rd_bin !== 4'b0000)
         $error("RESET ERROR: Read pointer not zero!");

      if (full !== 1'b0)
         $error("RESET ERROR: Full flag not zero!");

      if (empty !== 1'b1)
         $error("RESET ERROR: Empty flag not one!");
end
endmodule
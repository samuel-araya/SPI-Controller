module fifo(
    input wr_clk,
    input rd_clk,
    input rst,
    input wr_en,
    input rd_en,
    input [7:0] data_in,

    output [7:0] data_out,
    output full,
    output empty
);
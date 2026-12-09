module baud_generator(
    input clk,
    input rst,
    input [1:0] baud_select,

    output reg baud_tick
);
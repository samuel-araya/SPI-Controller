module uart_transmitter(
    input clk,
    input rst,
    input baud_tick,
    input [7:0] tx_data,
    input tx_start,

    output reg Tx,
    output reg busy
);
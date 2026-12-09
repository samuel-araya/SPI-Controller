module spi_receiver(
    input SCLK,
    input rst,
    input CS,
    input MOSI,

    output reg [7:0] rx_data,
    output reg rx_valid
);
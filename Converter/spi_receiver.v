module spi_receiver(
    input SCLK,
    input rst,
    input CS,
    input MOSI,

    output reg [7:0] rx_data,
    output reg rx_valid
);

    reg [2:0] bit_count;

    always @(posedge SCLK or posedge rst)
    begin
        if (rst)
        begin
            bit_count <= 3'b000;
            rx_valid <= 1'b0;
            rx_data <= 8'b00000000;
        end
        else if (CS == 1'b0)
        begin
            if(bit_count < 3'b111)
            begin
                rx_data <= {rx_data[6:0], MOSI}; // Shift in data
                rx_valid <= 1'b0; // Data is not valid until 8 more bits are received
            end
            else 
            begin
                rx_valid <= 1'b1; // Data is valid for 8 bits received
            end
            bit_count <= bit_count + 1;
        end
    end
endmodule


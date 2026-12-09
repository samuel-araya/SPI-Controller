module SPI_Converter(
    input CLK, // synchronous clock from input controller
    input MOSI,
    output reg MISO,
    output reg Tx,
    input wire Rx,
    //output SCLK,
    //SDA
    input CS,
    output reg [3:0] counter
);

// reg [3:0] counter = 4'b0000;
initial
begin
    counter = 4'b0000;
end
reg buffer = 1'b0;
reg start = 1'b0;
reg stop = 1'b1;

always @(posedge CLK)
begin
    if (CS == 1'b0)
    begin
        buffer <= MOSI;
        if(counter == 0)
        begin
            Tx <= start; // start bit
        end
        else if (counter == 9)
        begin
            Tx <= stop; // stop bit
        end
        else
        begin
            Tx <= buffer; // data bits
        end

        if (counter < 9)
        begin
            counter <= counter + 1;
        end
        else
        begin
            counter <= 0;
        end        
    end
end
endmodule
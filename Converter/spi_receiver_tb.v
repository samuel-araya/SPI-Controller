`timescale 1ns/1ps
`include "spi_receiver.v"

module spi_receiver_tb;

    // Inputs to DUT (driven by testbench)
    reg SCLK;
    reg rst;
    reg CS;
    reg MOSI;

    // Outputs from DUT (monitored by testbench)
    wire [7:0] rx_data;
    wire rx_valid;

    // Instantiate the Device Under Test (DUT)
    spi_receiver dut (
        .SCLK(SCLK),
        .rst(rst),
        .CS(CS),
        .MOSI(MOSI),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    // Clock generation (50 MHz -> 20ns period)
    initial begin
        SCLK = 1'b0;
        forever #10 SCLK = ~SCLK;
    end

    // Stimulus and waveform dumping
    initial begin
        $dumpfile("test_spi_receiver.vcd");
        $dumpvars(0, spi_receiver_tb);

        // Initialize inputs
        rst = 1'b1; // Start with reset active
        CS = 1'b1;  // Start with CS high (inactive)
        MOSI = 1'b0;

        // Release reset after some time
        #30 rst = 1'b0;

        // Add your test stimulus here
        #50 CS = 1'b0; // Activate CS
            MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #60 CS = 1'b1; // Deactivate CS

        // End simulation
        #50 $finish;
    end
endmodule
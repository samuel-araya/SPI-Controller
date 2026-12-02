`timescale 1ns/1ps
`include "SPI_Converter.v"

module converter_tb;

    // Inputs to DUT (driven by testbench)
    reg CLK;
    reg MOSI;
    reg CS;
    reg Rx;

    // Outputs from DUT (monitored by testbench)
    wire MISO;
    wire Tx;
    wire [3:0] counter;

    // Instantiate the Device Under Test (DUT)
    SPI_Converter dut (
        .CLK(CLK),
        .MOSI(MOSI),
        .MISO(MISO),
        .Tx(Tx),
        .Rx(Rx),
        .CS(CS),
        .counter(counter)
    );

    // Clock generation (50 MHz -> 20ns period)
    initial begin
        CLK = 1'b0;
        forever #10 CLK = ~CLK;
    end

    // Stimulus and waveform dumping
    initial begin
        $dumpfile("test_converter.vcd");
        $dumpvars(0, converter_tb);

        // Initialize inputs
        MOSI = 1'b0;
        CS = 1'b1; // Start with CS high (inactive)
        Rx = 1'b0;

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
        #60 CS = 1'b1; // Deactivate CS

        // End simulation
        #100 $finish;
    end
endmodule

// `timescale 1ns/1ps
// `include "spi_controller.v"

// module spi_tb;

//     // Inputs to DUT (driven by testbench)
//     reg CLK2;
//     reg MISO2;

//     // Outputs from DUT (monitored by testbench)
//     wire MOSI2;
//     wire SS2;
//     wire SCLK2;

//     // Instantiate the Device Under Test (DUT)
//     spi_controller dut (
//         .MOSI(MOSI2),
//         .MISO(MISO2),
//         .SS(SS2),
//         .SCLK(SCLK2),
//         .CLK(CLK2)
//     );

//     // Clock generation (50 MHz -> 20ns period)
//     initial begin
//         CLK2 = 1'b0;
//         forever #10 CLK2 = ~CLK2;
//     end

//     // Stimulus and waveform dumping
//     initial begin
//         $dumpfile("test_spi.vcd");
//         $dumpvars(0, spi_tb);

//         // Initialize inputs
//         MISO2 = 1'b0;

//         // Add your test stimulus here
//         #200;

//         // End simulation
//         $finish;
//     end

// endmodule

`timescale 1ns/1ps
`include "SPI_Converter.v"

module spi_tb;

    // Inputs to DUT (driven by testbench)
    reg CLK;
    reg MOSI;
    reg CS;
    reg Rx;

    // Outputs from DUT (monitored by testbench)
    wire MISO;
    wire Tx;

    // Instantiate the Device Under Test (DUT)
    SPI_Converter dut (
        .CLK(CLK),
        .MOSI(MOSI),
        .MISO(MISO),
        .Tx(Tx),
        .Rx(Rx),
        .CS(CS)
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
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 MOSI = 1'b1; // Send data bit
        #20 MOSI = 1'b0; // Send data bit
        #20 CS = 1'b1; // Deactivate CS

        // End simulation
        #100 $finish;
    end
endmodule

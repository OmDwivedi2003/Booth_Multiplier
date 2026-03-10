// Testbench for Booth Multiplier
// Used to verify multiplication of signed numbers

`timescale 1ns/1ps

module booth_tb;

reg clk;
reg reset;
reg [3:0] multiplicand;
reg [3:0] multiplier;

wire [7:0] product;

// Instantiate DUT (Device Under Test)
booth_multiplier_top DUT(
    .clk(clk),
    .reset(reset),
    .multiplicand(multiplicand),
    .multiplier(multiplier),
    .product(product)
);

// clock generation
always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;

    // Apply reset for some time
    #10 reset = 0;

    // Test case 1
    multiplicand = 4'd3;
    multiplier   = 4'd2;

    #50;

    // Test case 2
    multiplicand = -3;
    multiplier   = 2;

    #50;

    // Test case 3
    multiplicand = -2;
    multiplier   = -3;

    #50;

    $finish;
end

endmodule

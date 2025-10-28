// Testbench for D-Flipflop module
`timescale 1ns / 1ps

module dff_testbench;
  
  // DUT (Device Under Test) inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Instantiate the D-Flipflop module
  dff dff_inst (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation - 10ns period (100MHz)
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5ns
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Reset the DFF
    #10;
    reset = 0;
    
    // Test different input values
    #20 d = 1;    // Set D to 1
    #20 d = 0;    // Set D to 0
    #20 d = 1;    // Set D to 1 again
    #20 d = 0;    // Set D to 0 again
    
    // Test reset functionality
    #15 reset = 1; // Reset output
    #10 reset = 0;
    
    // Continue with more tests
    d = 1;
    #20 d = 0;
    #20 d = 1;
    
    // End simulation
    #20 $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end
  
  // Dump file for waveform viewing
  initial begin
    $dumpfile("dff_testbench.vcd");
    $dumpvars(0, dff_testbench);
  end

endmodule

// D-Flipflop module (for reference/testing)
module dff(clk, reset, d, q, q_bar);
  input clk, reset, d;
  output reg q;
  output q_bar;
  
  assign q_bar = ~q;
  
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end
endmodule
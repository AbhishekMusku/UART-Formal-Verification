//////////////////////////////////////////////////////////////////////
// File Downloaded from http://www.nandland.com
//////////////////////////////////////////////////////////////////////
 
// This testbench will exercise both the UART Tx and Rx.
// It sends out byte 0xAB over the transmitter
// It then exercises the receive by receiving byte 0x3F
//`timescale 1ns/10ps
/* 
`include "uart_tx.sv"
`include "uart_rx.sv"
 
module uart_tb ();
 
  // Testbench uses a 10 MHz clock
  // Want to interface to 115200 baud UART
  // 10000000 / 115200 = 87 Clocks Per Bit.
  parameter c_CLOCK_PERIOD_NS = 100;
  parameter c_CLKS_PER_BIT    = 87;
  parameter c_BIT_PERIOD      = 8600;
   
  reg r_Clock = 0;
  reg r_Tx_DV = 0;
  wire w_Tx_Done;
  reg [7:0] r_Tx_Byte = 0;
//  reg r_Rx_Serial = 1;
  wire t_Rx_Serial;
  wire [7:0] w_Rx_Byte;
  wire r_Rx_DV;
   

   
  uart_rx #(.CLKS_PER_BIT(c_CLKS_PER_BIT)) UART_RX_INST
    (.i_Clock(r_Clock),
     .i_Rx_Serial(t_Rx_Serial),
     .o_Rx_DV(r_Rx_DV),
     .o_Rx_Byte(w_Rx_Byte)
     );
   
  uart_tx #(.CLKS_PER_BIT(c_CLKS_PER_BIT)) UART_TX_INST
    (.i_Clock(r_Clock),
     .i_Tx_DV(r_Tx_DV),
     .i_Tx_Byte(r_Tx_Byte),
     .o_Tx_Active(),
     .o_Tx_Serial(t_Rx_Serial),
     .o_Tx_Done(w_Tx_Done)
     );
 
   
  always
    #(c_CLOCK_PERIOD_NS/2) r_Clock <= !r_Clock;
 
   
  // Main Testing:
  initial
    begin
      // Tell UART to send a command (exercise Tx)
      @(posedge r_Clock);
      @(posedge r_Clock);
      r_Tx_DV <= 1'b1;
	  r_Tx_Byte <= 8'h3f;
      @(posedge r_Clock);
      r_Tx_DV <= 1'b0;
     // @(posedge r_Rx_DV);   
      // Check that the correct command was received
	  @(posedge r_Rx_DV);
	 // #100000;
	  @(posedge r_Clock);
      if (w_Rx_Byte == 8'h3f)
        $display("Test Passed - Correct Byte Received");
      else
        $display("Test Failed - Incorrect Byte Received %h", w_Rx_Byte);
		      @(posedge r_Clock);
      @(posedge r_Clock);
	        @(posedge r_Clock);
      @(posedge r_Clock);
      $finish(); 
    end
   
endmodule */

//////////////////////////////////////////////////////////////////////
// File Downloaded from http://www.nandland.com
//////////////////////////////////////////////////////////////////////
 
// This testbench exercises the UART wrapper module.
// It tests the transmission and reception of a byte.

`include "uart_wrapper.sv"
 
module uart_tb;

  // Testbench uses a 10 MHz clock
  // Want to interface to 115200 baud UART
  // 10000000 / 115200 = 87 Clocks Per Bit.
  parameter c_CLOCK_PERIOD_NS = 100;
  parameter c_CLKS_PER_BIT    = 87;
   
  reg r_Clock = 0;
  reg r_Tx_DV = 0;
  reg [7:0] r_Tx_Byte = 0;
  wire w_Tx_Done;
  wire w_Rx_DV;
  wire [7:0] w_Rx_Byte;

  // Instantiate the UART Wrapper
  uart_wrapper #(.CLKS_PER_BIT(c_CLKS_PER_BIT)) UART_WRAPPER_INST
    (
     .i_Clock(r_Clock),
     .i_Tx_DV(r_Tx_DV),
     .i_Tx_Byte(r_Tx_Byte),
     .o_Tx_Done(w_Tx_Done),
     .o_Rx_DV(w_Rx_DV),
     .o_Rx_Byte(w_Rx_Byte)
     );

  // Generate Clock
  always
    #(c_CLOCK_PERIOD_NS / 2) r_Clock <= !r_Clock;

  // Main Testing
  initial
    begin
      // Send a byte over UART
      @(posedge r_Clock);
      @(posedge r_Clock);
      r_Tx_DV <= 1'b1;
      r_Tx_Byte <= 8'h3F; // Byte to transmit
      @(posedge r_Clock);
      r_Tx_DV <= 1'b0;

      // Wait for reception
      @(posedge w_Rx_DV);
      @(posedge r_Clock);

      // Check received byte
      if (w_Rx_Byte == 8'h3F)
        $display("Test Passed - Correct Byte Received");
      else
        $display("Test Failed - Incorrect Byte Received: %h", w_Rx_Byte);

      // End simulation
      @(posedge r_Clock);
      $finish;
    end

endmodule

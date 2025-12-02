module uart_wrapper
  #(parameter CLKS_PER_BIT = 87)
  (
   input        i_Clock,
   input 		rst,
   input        i_Tx_DV,
   input  [7:0] i_Tx_Byte,
   output       o_Tx_Done,
   output       o_Rx_DV,
   output [7:0] o_Rx_Byte
   );

  // Internal signal to connect Tx and Rx
  wire t_Rx_Serial;

  // Instantiate UART Transmitter
  uart_tx #(.CLKS_PER_BIT(CLKS_PER_BIT)) UART_TX_INST
    (
     .i_Clock(i_Clock),
	 .rst(rst),
     .i_Tx_DV(i_Tx_DV),
     .i_Tx_Byte(i_Tx_Byte),
     .o_Tx_Active(),
     .o_Tx_Serial(t_Rx_Serial),
     .o_Tx_Done(o_Tx_Done)
     );

  // Instantiate UART Receiver
  uart_rx #(.CLKS_PER_BIT(CLKS_PER_BIT)) UART_RX_INST
    (
     .i_Clock(i_Clock),
	 .rst(rst),
     .i_Rx_Serial(t_Rx_Serial),
     .o_Rx_DV(o_Rx_DV),
     .o_Rx_Byte(o_Rx_Byte)
     );

endmodule

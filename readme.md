# UART Protocol Verification using SystemVerilog & Formal Methods

## Overview
This project implements a Universal Asynchronous Receiver-Transmitter (UART) protocol in SystemVerilog and verifies it using a comprehensive Assertion-Based Verification (ABV) environment.

The focus of this project is not just on RTL design, but on ensuring design robustness through **Formal Property Verification (FPV)** and **Formal X-Propagation (FXP)** analysis. The verification environment utilizes SystemVerilog Assertions (SVA) to validate protocol compliance, state machine transitions, and end-to-end data integrity.

## Key Features
- **RTL Design:** Modular UART Transmitter and Receiver (Configurable 8N1 format: 8 Data bits, No Parity, 1 Stop bit).
- **Assertion-Based Verification:** Over 30 concurrent assertions covering bit timing, state reachability, and protocol violations.
- **Formal Property Verification (FPV):** Mathematical proofs of design correctness using Synopsys VC Formal.
- **X-Propagation Analysis (FXP):** Verification of reset behavior and uninitialized register propagation to prevent metastability issues.
- **Simulation:** Directed testbench for functional simulation using ModelSim/Questa.

## Project Structure

```text
UART-Formal-Verification
├── RTL/
│   ├── uart_tx.sv          # UART Transmitter Design
│   ├── uart_rx.sv          # UART Receiver Design
│   ├── uart_wrapper.sv     # Top-level Wrapper connecting TX and RX
│   ├── bind_file.sva       # Binds SVA modules to RTL instances
│   └── filelist            # Compilation list 
├── assertions/
│   ├── transmitter_sva.sva # Assertions for TX state machine and timing
│   ├── receiver_sva.sva    # Assertions for RX sampling and data validity
│   └── wrapper_sva.sva     # End-to-end assertions (Data Integrity)
├── simulation/
│   ├── uart_tb.sv          # SystemVerilog Testbench
│   └── run.do              # ModelSim/Questa execution script
└── formal/
    ├── fpv_run.tcl         # TCL script for Formal Property Verification
    └── fxp_run.tcl         # TCL script for X-Propagation Analysis
```

## Design Specifications
- **Baud Rate:** Configurable via CLKS_PER_BIT parameter (Default: 87 clocks/bit for 115200 baud at 10MHz).
- **Data Format:** Start Bit (0), 8 Data Bits, Stop Bit (1).
- **Flow Control:** None (Simple 3-wire interface).

## Verification Strategy

### 1. SystemVerilog Assertions (SVA)
Custom assertions were developed to verify the FSM states and timing. Key assertions include:
- `p_valid_state`: Ensures FSM never enters undefined states.
- `p_start_bit_transition`: Validates correct transition from IDLE to START upon data valid signal.
- `data_propagation`: Checks that tx_serial matches rx_serial instantaneously.
- `tx_to_rx_causal_flow`: An end-to-end check verifying that data sent by the TX is correctly received by the RX within the calculated frame time.

### 2. Formal Property Verification (FPV)
Using Synopsys VC Formal, the design was constrained to prove that no illegal states or protocol violations can occur under any valid input sequence.
- **Bug Found & Fixed:** FPV traces initially identified a bug where the Transmitter FSM jumped from IDLE to START without a valid enable signal. This was debugged using counter-example waveforms and fixed in the final RTL.

### 3. Formal X-Propagation (FXP)
FXP analysis was run to ensure that X (unknown) states do not propagate through the logic, particularly regarding reset initialization.
- **Result:** The design is proven "X-optimism" free, ensuring deterministic behavior out of reset.

## How to Run

### Simulation (ModelSim/Questa)
1. Navigate to the `simulation/` directory.
2. Launch ModelSim/Questa.
3. Run the DO script:
   ```tcl
   do run.do
   ```
4. This compiles the design, binds the assertions, and runs the testbench.

### Formal Verification (VC Formal / JasperGold)
1. Ensure you have access to a formal verification tool (e.g., Synopsys VC Formal).
2. Run the FPV script:
   ```bash
   vcf -f formal/fpv_run.tcl
   ```
3. Run the FXP script:
   ```bash
   vcf -f formal/fxp_run.tcl
   ```

## Results
- **FPV Status:** 31 Properties Passed, 0 Failures (Final Run).
- **Waveform Analysis:** The simulation confirms that `o_Rx_Byte` matches `i_Tx_Byte` exactly after the transmission delay.


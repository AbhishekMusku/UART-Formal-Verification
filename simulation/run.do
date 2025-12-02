vlib work
vdel -all
vlib work
vlog uart_tx.sv
vlog uart_rx.sv
vlog uart_tb.sv
vlog uart_wrapper.sv

# Load the simulation
vsim work.uart_tb
vsim work.uart_tb -voptargs=+acc
add wave -r *
run -all


# Run the simulation


set_fml_appmode FPV
set design uart_wrapper

read_file -top $design -format sverilog -sva -vcs {-f ../RTL/filelist}

create_clock i_Clock -period 100
create_reset rst -sense low

sim_run -stable
sim_save_reset



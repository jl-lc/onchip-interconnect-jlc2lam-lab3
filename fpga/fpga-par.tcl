create_project -force par ./par -part xc7z020clg400-1
set_property board_part www.digilentinc.com:pynq-z1:part0:1.0 [current_project]
add_files ../rtl/torus_xbar_1b.v
add_files ../rtl/dor.v
add_files ../rtl/dor_bp.v
add_files ../rtl/dor_credit.v
add_files ../rtl/torus_switch.v
add_files ../rtl/torus_switch_bp.v
add_files ../rtl/torus_switch_credit.v
add_files ../rtl/common_pkg.sv
add_files ../rtl/credit_bp_rx.sv
add_files ../rtl/credit_bp_tx.sv
add_files ../rtl/noc_if.sv
add_files ../rtl/shadow_reg_combi.v
add_files ../rtl/fifo32.sv
add_files torus_switch.xdc

set_property FILE_TYPE SystemVerilog [get_files ../rtl/dor.v]
set_property FILE_TYPE SystemVerilog [get_files ../rtl/dor_bp.v]
set_property FILE_TYPE SystemVerilog [get_files ../rtl/dor_credit.v]
set_property FILE_TYPE SystemVerilog [get_files ../rtl/torus_switch.v]
set_property FILE_TYPE SystemVerilog [get_files ../rtl/torus_switch_bp.v]
set_property FILE_TYPE SystemVerilog [get_files ../rtl/torus_switch_credit.v]

update_compile_order -fileset sources_1
set_property top $argv [current_fileset]

set_property -name {STEPS.SYNTH_DESIGN.ARGS.MORE OPTIONS} -value {-mode out_of_context} -objects [get_runs synth_1]

launch_runs synth_1 -jobs 4
wait_on_run synth_1

launch_runs impl_1 -jobs 4
wait_on_run impl_1

open_run synth_1 -name synth_1
write_verilog -force -mode funcsim fpga-post-synth.v

open_run impl_1 -name impl_1
write_verilog -force -mode timesim -sdf_anno true -sdf_file fpga-post-par.sdf fpga-post-par.v
write_sdf -force fpga-post-par.sdf

report_utilization -file fpga-par-utilization.$argv.txt
report_timing -file fpga-par-timing.$argv.txt

exit

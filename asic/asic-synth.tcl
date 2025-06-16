set_app_var target_library "/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gplusbc.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gpluswcl.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gplustc.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gpluslt.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gpluswcz.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gpluswc.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gplusml.db"

set_app_var link_library "* /CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gplusbc.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gpluswcl.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gplustc.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gpluslt.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gpluswcz.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gpluswc.db \
/CMC/kits/tsmc_65nm_libs/tcbn65gplus_200a/TSMCHOME/digital/Front_End/timing_power_noise/NLDM/tcbn65gplus_140b/tcbn65gplusml.db"


saif_map -start

analyze -format sverilog ../rtl/torus_xbar_1b.v
analyze -format sverilog ../rtl/dor.v
analyze -format sverilog ../rtl/dor_bp.v
analyze -format sverilog ../rtl/dor_credit.v
analyze -format sverilog ../rtl/torus_switch.v
analyze -format sverilog ../rtl/torus_switch_bp.v
analyze -format sverilog ../rtl/torus_switch_credit.v
analyze -format sverilog ../rtl/common_pkg.sv
analyze -format sverilog ../rtl/credit_bp_rx.sv
analyze -format sverilog ../rtl/credit_bp_tx.sv
analyze -format sverilog ../rtl/noc_if.sv
analyze -format sverilog ../rtl/shadow_reg_combi.v
analyze -format sverilog ../rtl/fifo32.sv

elaborate $asictop
current_design $asictop

check_design

create_clock clk -name ideal_clock1 -period 1

compile

saif_map -create_map -input "$asictop.saif" -source_instance "TOP/$asictop"

saif_map -type ptpx -write_map "asic-post-synth.$asictop.namemap"

write -format verilog -hierarchy -output asic-post-synth.$asictop.v
write -format ddc     -hierarchy -output asic-post-synth.$asictop.ddc

report_timing -nosplit -transition_time -nets -attributes > asic-post-synth-timing.$asictop.rpt
report_area -nosplit -hierarchy                           > asic-post-synth-area.$asictop.rpt
report_power -nosplit -hierarchy                          > asic-post-synth-power.$asictop.rpt

exit

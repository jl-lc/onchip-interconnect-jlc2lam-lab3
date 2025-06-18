TEST ?= dor
D_W ?= 32
X_W ?= 2
Y_W ?= 2

DATA_FILE ?= $(TEST)_input.hex
DATA_DIR ?= data
DATA_PATH ?= $(DATA_DIR)/$(DATA_FILE)
DEFINE_X ?= 2
DEFINE_Y ?= 2
RUN_CYCLES ?= 1024
PIPELINE_STAGES ?= 0
VC_FIFO_DEPTH ?= 32

SIM_DIR = sim/
VCD ?= 0
VCD_FILE_STR ?= $(TEST).vcd
SRC =  rtl/torus_switch.sv rtl/dor.sv rtl/torus_xbar_1b.sv tb/simple_pipe.sv tb/torus_client.sv
TOP = top

VFLAGS = -DDATA_PATH=\"../$(DATA_PATH)\" -DTRACE_FILE=\"output.hex\" -DMAX_TEST_DEPTH=4096

ASIC_TORUS_STR = "set asictop $(TEST); set datawidth $(D_W); set xwidth $(X_W); set ywidth $(Y_W)"

ifeq ($(VCD), 1)
VFLAGS+= --trace
_CFLAGS+= -DVCD -CFLAGS -DVCD_FILE=\\\"$(VCD_FILE_STR)\\\"
endif

ifeq ($(patsubst %credit,,$(TEST)),)
SRC = rtl/fifo32.sv rtl/common_pkg.sv rtl/torus_switch_credit.sv rtl/dor_credit.sv rtl/credit_bp_rx.sv rtl/credit_bp_tx.sv rtl/noc_if.sv tb/torus_credit_client.sv rtl/torus_xbar_1b.sv tb/simple_pipe.sv rtl/matrix_arbiter.sv
else ifeq ($(patsubst %bp,,$(TEST)),)
SRC = rtl/fifo32.sv rtl/torus_switch_bp.sv rtl/dor_bp.sv rtl/shadow_reg_combi.sv rtl/torus_xbar_1b.sv tb/torus_bp_client.sv tb/torus_credit_client.sv tb/simple_pipe.sv
endif

ifeq ($(patsubst %matrix_arb,,$(TEST)),)
SRC = rtl/matrix_arbiter.sv
else
VFLAGS+= -GX=$(DEFINE_X) -GY=$(DEFINE_Y) -GVC_FIFO_DEPTH=$(VC_FIFO_DEPTH) -GPIPELINE_STAGES=$(PIPELINE_STAGES)
endif


compile: $(SRC) tb/test_base.cpp
	mkdir -p $(SIM_DIR)
	verilator $(VFLAGS) -sv \
		-CFLAGS $(_CFLAGS) \
		-Irtl \
		-Itb \
		--clk clk \
		--cc $(SRC) \
		tb/test_$(TEST).sv \
		--exe tb/test_base.cpp \
		-top-module top \
		--Mdir $(SIM_DIR)
	make -C $(SIM_DIR) -f V$(TOP).mk V$(TOP) 

run: compile
	echo "Verilator Running Test"
	cd $(SIM_DIR) && ./V$(TOP) $(RUN_CYCLES)

prep: rtl/* tb/* data/*
	make clean
	make run TEST=dor DATA_FILE=dor_input0.hex
	mv $(SIM_DIR)/output.hex $(DATA_DIR)/dor_golden.hex
	make clean
	make run TEST=dor DATA_FILE=dor_input1.hex DEFINE_X=1 DEFINE_Y=3
	mv $(SIM_DIR)/output.hex $(DATA_DIR)/dor_golden_2.hex
	make clean
	make run TEST=torus_switch DATA_FILE=torus_switch0_input.hex
	mv $(SIM_DIR)/output.hex $(DATA_DIR)/torus_switch_golden.hex
	make clean
	make run TEST=torus_switch DEFINE_X=1 DEFINE_Y=3 DATA_FILE=torus_switch1_input.hex
	mv $(SIM_DIR)/output.hex $(DATA_DIR)/torus_switch_golden_2.hex
	make clean
	make run TEST=dor_bp DEFINE_X=0 DEFINE_Y=0
	mv $(SIM_DIR)/output.hex $(DATA_DIR)/dor_bp_golden.hex
	make clean
	#make run TEST=dor_credit DATA_FILE=dor_credit_basic.hex DEFINE_X=2 DEFINE_Y=2
	#mv $(SIM_DIR)/output.hex $(DATA_DIR)/dor_credit_basic_golden.hex
	#make clean
	#make run TEST=dor_credit DATA_FILE=dor_credit_stress.hex DEFINE_X=2 DEFINE_Y=2
	#mv $(SIM_DIR)/output.hex $(DATA_DIR)/dor_credit_stress_golden.hex
	#make clean
	#make run TEST=matrix_arb
	#mv $(SIM_DIR)/output.hex $(DATA_DIR)/matrix_arb_golden.hex
	#make clean


fpga-run:
	cd fpga; vivado -mode tcl -source fpga-par.tcl -tclargs torus_switch $(D_W) $(X_W) $(Y_W); cd ..
	cd fpga; vivado -mode tcl -source fpga-par.tcl -tclargs torus_switch_bp $(D_W) $(X_W) $(Y_W); cd ..
	cd fpga; vivado -mode tcl -source fpga-par.tcl -tclargs torus_switch_credit $(D_W) $(X_W) $(Y_W); cd ..

asic-run:
	cd asic; dc_shell-xg-t -f asic-synth.tcl -x "set asictop torus_switch; set datawidth 1"; innovus -64 -no_gui -execute "set asictop torus_switch; set datawidth 1" -files asic-par.tcl; cd ..
	cd asic; dc_shell-xg-t -f asic-synth.tcl -x "set asictop torus_switch_bp; set datawidth 1"; innovus -64 -no_gui -execute "set asictop torus_switch_bp; set datawidth 1" -files asic-par.tcl; cd ..
	cd asic; dc_shell-xg-t -f asic-synth.tcl -x "set asictop torus_switch_credit; set datawidth 1"; innovus -64 -no_gui -execute "set asictop torus_switch_credit; set datawidth 1" -files asic-par.tcl; cd ..

asic-custom-cell:
	cd customcell; dc_shell-xg-t -f asic-synth.tcl -x "set asictop torus_switch; set datawidth 1"; innovus -64 -no_gui -execute "set asictop torus_switch; set datawidth 1" -files asic-par.tcl; cd ..
	cd customcell; dc_shell-xg-t -f asic-synth.tcl -x "set asictop torus_switch_bp; set datawidth 1"; innovus -64 -no_gui -execute "set asictop torus_switch_bp; set datawidth 1" -files asic-par.tcl; cd ..
	cd customcell; dc_shell-xg-t -f asic-synth.tcl -x "set asictop torus_switch_credit; set datawidth 1"; innovus -64 -no_gui -execute "set asictop torus_switch_credit; set datawidth 1" -files asic-par.tcl; cd ..

grade.csv: grade.sh rtl/* tb/* data/*
	./grade.sh > grade.csv

.PHONY: clean grade.csv

clean:
	rm -rf $(SIM_DIR)

#!/bin/tcsh

source env.csh

./grade_verilator.sh
./grade_fpga.sh
./grade_asic.sh

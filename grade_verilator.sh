#!/bin/zsh

make clean
make run TEST=dor DATA_FILE=dor_input0.hex
out1=`python3.9 scripts/diff_output.py -t torus_switch -i sim/output.hex -g data/dor_golden.hex `
dat1=`echo $out1 | grep "Thank Mr. Goose" | wc -l`

make clean
make run TEST=dor DATA_FILE=dor_input1.hex DEFINE_X=1 DEFINE_Y=3
out2=`python3.9 scripts/diff_output.py -t torus_switch -i sim/output.hex -g data/dor_golden_2.hex `
dat2=`echo $out2 | grep "Thank Mr. Goose" | wc -l`

make clean
make run TEST=torus_switch DATA_FILE=torus_switch0_input.hex
out3=`python3.9 scripts/diff_output.py -t torus_switch -i sim/output.hex -g data/torus_switch_golden.hex `
dat3=`echo $out3 | grep "Thank Mr. Goose" | wc -l`

make clean
make run TEST=torus_switch DEFINE_X=1 DEFINE_Y=3 DATA_FILE=torus_switch1_input.hex
out4=`python3.9 scripts/diff_output.py -t torus_switch -i sim/output.hex -g data/torus_switch_golden_2.hex `
dat4=`echo $out4 | grep "Thank Mr. Goose" | wc -l`

make clean
make run TEST=dor_bp DEFINE_X=0 DEFINE_Y=0
out5=`python3.9 scripts/diff_output.py -t torus_switch -i sim/output.hex -g data/dor_bp_golden.hex `
dat5=`echo $out5 | grep "Thank Mr. Goose" | wc -l`

make clean
make run TEST=dor_credit DATA_FILE=dor_credit_basic.hex DEFINE_X=2 DEFINE_Y=2
out6=`python3.9 scripts/diff_output.py -t dor_credit -i sim/output.hex -g data/dor_credit_basic_golden.hex`
dat6=`echo $out6 | grep "Thank Mr. Goose" | wc -l`

make clean
make run TEST=dor_credit DATA_FILE=dor_credit_stress.hex DEFINE_X=2 DEFINE_Y=2
out7=`python3.9 scripts/diff_output.py -t dor_credit -i sim/output.hex -g data/dor_credit_stress_golden.hex `
dat7=`echo $out7 | grep "Thank Mr. Goose" | wc -l`

make clean
make run TEST=torus_switch_credit RUN_CYCLES=32768 DEFINE_X=2 DEFINE_Y=2
out8=`python3.9 scripts/checkPacketLog.py -f sim/output.hex `
dat8=`echo $out8 | grep "Thank Mr. Goose" | wc -l`

make clean
make run TEST=torus_switch_bp RUN_CYCLES=32768 DEFINE_X=2 DEFINE_Y=2
out9=`python3.9 scripts/checkPacketLog.py -f sim/output.hex --bp `
dat9=`echo $out9 | grep "Thank Mr. Goose" | wc -l`

make clean
make run TEST=torus_switch_pipelined RUN_CYCLES=32768 DEFINE_X=2 DEFINE_Y=2 PIPELINE_STAGES=0
out10=`python3 scripts/checkPacketLog.py -f sim/output.hex --simple `
dat10=`echo $out10 | grep "Thank Mr. Goose" | wc -l`

if [[ $dat1 -gt 0 ]]; then dat1=10 else dat1=0; fi
if [[ $dat2 -gt 0 ]]; then dat2=8 else dat2=0; fi
if [[ $dat3 -gt 0 ]]; then dat3=8 else dat3=0; fi
if [[ $dat4 -gt 0 ]]; then dat4=8 else dat4=0; fi
if [[ $dat5 -gt 0 ]]; then dat5=8 else dat5=0; fi
if [[ $dat6 -gt 0 ]]; then dat6=8 else dat6=0; fi
if [[ $dat7 -gt 0 ]]; then dat7=8 else dat7=0; fi
if [[ $dat8 -gt 0 ]]; then dat8=8 else dat8=0; fi
if [[ $dat9 -gt 0 ]]; then dat9=8 else dat9=0; fi
if [[ $dat10 -gt 0 ]]; then dat10=8 else dat10=0; fi

#echo "dor,dor2,torus_switch,torus_switch2,dor_bp,dor_credit_basic,dor_credit_stress,torus_credit,torus_bp,torus_switch_pipelined"
echo "GRADE,$dat1,$dat2,$dat3,$dat4,$dat5,$dat6,$dat7,$dat8,$dat9,$dat10"



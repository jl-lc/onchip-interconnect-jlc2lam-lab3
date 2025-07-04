#!/bin/zsh

make fpga-run

declare -A util
declare -A timing

echo "
Synth Done
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣤⣤⣀⣀⡀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⡿⠋⠁⠈⠉⠛⢻⣶⡀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⠋⠀⠀⠀⠀⠀⠀⠀⢹⡇⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⡿⠁⠀⠀⢰⣿⠂⠀⢀⣤⣼⣿⡄⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⡿⠁⠀⠀⠀⠀⠀⣠⣶⠿⡛⡜⢿⣷⡀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⡿⠁⠀⠀⠀⠀⢀⣾⡿⠿⠿⣷⣼⣢⢻⣿⡀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⡇⠀⠀⠀⠀⠀⣼⠇⠀⠀⠀⠘⠻⣿⣤⣿⡃
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⠀⠀⠀⠀⠀⢰⡏⠀⠀⠀⠀⠀⠀⠈⠻⠟⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡟⠀⠀⠀⠀⠀⣸⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⠇⠀⠀⠀⠀⠀⢸⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⢀⣤⣶⢶⣦⣤⣀⣀⣀⣄⣠⣤⣤⣤⣤⣤⣴⡾⢿⡄⠀⠀⠀⠀⠀⢸⡷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⢀⣾⠏⠀⠀⠈⠉⠉⠉⠉⠉⠉⠀⠀⠀⠀⠀⠀⠀⠈⢻⣆⡀⢀⣀⣤⠾⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠸⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣻⢿⠉⠀⠀⠈⠻⣷⣄⠀⠀⠀⠀⠀⠀⠀
⠀⢻⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡿⣽⣻⠀⠀⠀⠀⠀⠈⢻⣧⠀⠀⠀⠀⠀⠀
⠀⠀⠹⣧⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣻⢷⣿⠀⠀⠀⠀⠀⠀⠀⣿⡇⠀⠀⠀⠀⠀
⠀⠀⠀⠙⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡷⣯⣿⢾⠀⠀⠀⠀⠀⠀⠀⢻⡇⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠘⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣾⢿⡽⣟⡿⠀⠀⠀⠀⠀⠀⠀⢸⣇⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠸⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⣯⣿⡽⣯⠇⠀⠀⠀⠀⠀⠀⠀⣸⡟⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⢹⣧⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠓⠋⠁⠀⠀⠀⠀⠀⠀⠀⢠⣿⠁⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⢻⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣴⠿⠁⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠈⢿⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⠃⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣦⡀⠀⠀⠀⠀⣀⣀⣀⠀⠀⠀⢀⡀⠀⠀⣀⣼⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣶⣶⣶⣿⡟⠉⠛⠛⣶⠛⠛⢻⣿⣾⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢘⣿⢩⡙⣿⣄⠀⠀⠀⠀⠀⠀⣾⣏⢹⣿⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⡟⢢⠱⡩⢿⣆⠀⠀⠀⠀⢸⣿⢄⠫⡹⠟⠿⣻⣷⣦⡀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣋⠬⢥⢣⡑⢎⣿⣦⠀⠀⠀⠀⠻⣯⣶⣡⢋⠖⡡⣾⣾⠗⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢾⣯⣴⣿⣶⡣⣼⣦⣙⣿⡆⠀⠀⠀⠀⠈⠛⠿⣾⣼⣷⣿⡿⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⠉⠀⠘⠿⠟⠛⠛⠋⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠋⠀⠀⠀⠀⠀⠀⠀⠀"

for i in torus_switch torus_switch_bp torus_switch_credit
do

  echo "Checking $i"
  # Check FPGA results
  gold_lut=`cat fpga/fpga-par-utilization.$i.golden.1.txt | grep "Slice LUTs" | head -n 1 | cut -d"|" -f 3 | sed s/\ //g`
  gold_ff=`cat fpga/fpga-par-utilization.$i.golden.1.txt | grep "Slice Registers" | head -n 1 | cut -d"|" -f 3 | sed s/\ //g`
  synth_lut=`cat fpga/fpga-par-utilization.$i.1.txt | grep "Slice LUTs" | head -n 1 | cut -d"|" -f 3 | sed s/\ //g`
  synth_ff=`cat fpga/fpga-par-utilization.$i.1.txt | grep "Slice Registers" | head -n 1 | cut -d"|" -f 3 | sed s/\ //g`
  
  echo "𓅬 gold_lut=$gold_lut, synth_lut=$synth_lut"
  echo "𓅬 gold_ff=$gold_ff, synth_ff=$synth_ff"


  diff_lut=`expr 100 \* \( $synth_lut - $gold_lut \) \/ \( 1 + $gold_lut \)`
  diff_ff=`expr 100 \* \( $synth_ff - $gold_ff \) \/ \( 1 + $gold_ff \)`

  echo "𓅬 diff_lut=$diff_lut, diff_ff=$diff_ff"

  # Check FPGA timing
  timing_met=`grep "MET" fpga/fpga-par-timing.$i.1.txt | wc -l`
  slack=`cat fpga/fpga-par-timing.$i.1.txt | grep Slack | cut -d" " -f11 | cut -d"n" -f1`

  echo "𓅮 timing_met=$timing_met, slack=$slack"

  if [[ $synth_lut -eq 0 || $diff_lut -gt 25 || $diff_ff -gt 25 ]]; then util[$i]=0; else util[$i]=2; fi
  if [[ $timing_met -eq 1 || $slack -gt -0.3 ]]; then timing[$i]=1 else timing[$i]=0; fi
  
  echo ""

done

# max 9
echo "GRADE,$util[torus_switch],$util[torus_switch_bp],$util[torus_switch_credit],$timing[torus_switch],$timing[torus_switch_bp],$timing[torus_switch_credit]"

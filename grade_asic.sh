#!/bin/zsh

make asic-run

declare -A util
declare -A timing

for i in torus_switch torus_switch_bp torus_switch_credit
do

  # Check ASIC area results
  gold_area=`cat asic/asic-post-par-area.$i.golden.1.rpt | grep "$i" | tr -s ' ' | cut -d" " -f3`
  par_area=`cat asic/asic-post-par-area.$i.1.rpt | grep "$i" | tr -s ' ' | cut -d" " -f3`

  diff_area=$((100 * ( $par_area - $gold_area ) / $gold_area))

  if [[ $par_area -eq 0 || $diff_area -gt 3 ]]; then util[$i]=0; else util[$i]=2; fi

  # Check ASIC timing results
  timing_met=`cat asic/asic-post-par-timing.$i.1.rpt | grep "slack" | grep "MET" | wc -l`
  slack=`cat asic/asic-post-par-timing.$i.1.rpt | grep "slack"  | tr -s ' ' | cut -d" " -f4`

  if [[ $timing_met -eq 1 || $slack -gt -0.3 ]]; then timing[$i]=1 else timing[$i]=0; fi

done

# max 9
echo "GRADE,$util[torus_switch],$util[torus_switch_bp],$util[torus_switch_credit],$timing[torus_switch],$timing[torus_switch_bp],$timing[torus_switch_credit]"

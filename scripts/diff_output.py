# Generates define file for accessing signals

import json
import sys
import os
import argparse
import csv

parser = argparse.ArgumentParser()
parser.add_argument('-t', dest='test', required=True)
parser.add_argument('-i', dest='input', required=True) # File to compare against golden
parser.add_argument('-g', dest='golden', required=True) # Golden output

args = parser.parse_args()

signalFile = f"./data/signals/{args.test}_signals.json"
with open(signalFile, 'r') as sigFp:
    signalJson = json.load(sigFp)

mismatched_rows = []

exceptionReceived = False

try:
    with open(args.input, 'r') as inputFp, open(args.golden, 'r') as goldenFp:
        in_csv = csv.reader(inputFp);
        golden_csv = csv.reader(goldenFp);

        h1 = next(in_csv)
        h2 = next(golden_csv)

        assert h1 == h2, "Invalid golden file for input"
        row_number = 1;
        
        for row in golden_csv:
            input_row = next(in_csv)

            eval_env = dict();
            for i in range(len(h1)):
                eval_env[h1[i]] = row[i]

            for i in range(len(h1)):
                variable = h1[i]
                if(variable in signalJson['compare_when_true'] and 
                   not eval(signalJson['compare_when_true'][variable], {}, eval_env)):
                    continue;

                if(input_row[i] != row[i]):
                    mismatched_rows.append([row_number, variable, input_row[i], row[i]]);
                
            row_number += 1;
except:
    exceptionReceived = True

ascii_thank = r'''
                                   ___
                               ,-""   `.
       Thank Mr. Goose       ,'  _   ' )`-._
                            /  ,' `-._<.===-'
                           /  /
                          /  ;
              _          /   ;
 (`._    _.-"" ""--..__,'    |
 <_  `-""                     \
  <`-                          :
   (__   <__.                  ;
     `-.   '-.__.      _.'    /
        \      `-.__,-'    _,'
         `._    ,    /__,-'
            ""._\__,'< <____
                 | |  `----.`.
                 | |        \ `.
                 ; |___      \-``
                 \   --<
                  `.`.<
                    `-'

'''


ascii_hisssss = r'''
                                                        _...--.
                                        _____......----'     .'
                                  _..-''                   .'
                                .'                       ./
                        _.--._.'                       .' |
                     .-'                           .-.'  /
  HISSSSS!!        .'   _.-.                     .  \   '
                 .'  .'   .'    _    .-.        / `./  :
               .'  .'   .'  .--' `.  |  \  |`. |     .'
            _.'  .'   .' `.'       `-'   \ / |.'   .'
         _.'  .-'   .'     `-.            `      .'
       .'   .'    .'          `-.._ _ _ _ .-.    :
      /    /o _.-'               .--'   .'   \   |
    .'-.__..-'                  /..    .`    / .'
  .'   . '                       /.'/.'     /  |
 `---'                                   _.'   '
                                       /.'    .'
                                        /.'/.'

'''

if(exceptionReceived):
    print(ascii_hisssss);
    print("FAIL: received error while processing. Did the simulation run successfully?");
    exit(1)

if(len(mismatched_rows) == 0):
    print(ascii_thank)
    print("SUCCESS: All rows match output")
    exit(1)

print(ascii_hisssss)
print(f"FAIL: {len(mismatched_rows)} mismatches in output. Results dumped to mismatch.csv")
with open("mismatch.csv", "w") as fp:
    writer = csv.writer(fp)
    writer.writerow(["row_number","signal","received","expected"])
    writer.writerows(mismatched_rows)


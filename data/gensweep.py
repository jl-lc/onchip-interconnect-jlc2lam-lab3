import argparse
import csv
import sys
import json
import random

parser = argparse.ArgumentParser()
parser.add_argument('-s', dest='signalFile', required=True); #helps define packing order and widths
parser.add_argument('-p', dest='parameterOverride'); 
parser.add_argument('-o', dest='outputFile', default='input.csv');

args = parser.parse_args()

with open(args.signalFile, 'r') as sigFp:
    signalJson = json.load(sigFp)

paramOverride = dict()
if(args.parameterOverride):
    with open(args.parameterOverride, 'r') as paramFp:
        paramOverride = json.load(paramFp)

for k, v in paramOverride.items():
    signalJson['parameters'][k] = v;

packOrder = sorted(signalJson['in_signals'])

with open(args.outputFile, 'w') as oFile:
    oCsvWriter = csv.writer(oFile)
    oCsvWriter.writerow(packOrder)

    for i in range(0, (1 << len(packOrder))):
        row = []
        for j in range(len(packOrder)):
            row.append(1 if (i & (1 << j)) else 0);
        oCsvWriter.writerow(row)


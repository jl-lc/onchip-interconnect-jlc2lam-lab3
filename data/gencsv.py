import argparse
import csv
import sys
import json
import random

parser = argparse.ArgumentParser()
parser.add_argument('-s', dest='signalFile', required=True); #helps define packing order and widths
parser.add_argument('-p', dest='parameterOverride'); 
parser.add_argument('-o', dest='outputFile', default='input.csv');
parser.add_argument('-n', dest='numGen', default=1024)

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
widths = []

for i in range(len(packOrder)):
    signalWidth = signalJson['in_signals'][packOrder[i]]
    if(isinstance(signalWidth, int)):
        widths.append(int(signalWidth))
    else:
        widths.append(eval(signalWidth, {}, signalJson['parameters']))

with open(args.outputFile, 'w') as oFile:
    oCsvWriter = csv.writer(oFile)
    oCsvWriter.writerow(packOrder)

    for i in range(args.numGen):
        row = []
        for j in widths:
            row.append(random.randint(0,(1 << (j-1))))
        oCsvWriter.writerow(row)

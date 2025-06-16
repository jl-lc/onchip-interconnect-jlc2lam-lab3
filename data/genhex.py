import argparse
import csv
import sys
import os
import json

parser = argparse.ArgumentParser()
parser.add_argument('-f', dest='inputFile', required=True);
parser.add_argument('-s', dest='signalFile', required=True); #helps define packing order and widths
parser.add_argument('-p', dest='parameterOverride'); 
parser.add_argument('-o', dest='outputFile', default = 'input.hex');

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

shifts = []
cummulator = 0
for i in range(len(packOrder)):
    shifts.append(cummulator)
    signalWidth = signalJson['in_signals'][packOrder[i]]
    if isinstance(signalWidth, int):
        cummulator += signalWidth
    else:
        cummulator += eval(signalWidth, {}, signalJson['parameters'])

with open(args.inputFile, 'r') as inFile, open(args.outputFile, 'w') as oFile:
    in_csv = csv.reader(inFile)
    signals = next(in_csv)
    indMap = dict()

    for i in range(len(signals)):
        indMap[signals[i]] = i;

    print(f"Packing contents of {args.inputFile}")

    for row in in_csv:
        packed = 0
        for i in range(len(packOrder)):
            packed = packed | (int(row[indMap[packOrder[i]]]) << shifts[i])

        oFile.write(f'{packed:x}\n')

    for row in in_csv:
        packed = 0
        for i in range(0, len(row)):
            packed = packed | (int(row[i]) << shifts[i])

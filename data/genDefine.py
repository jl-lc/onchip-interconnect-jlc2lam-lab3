# Generates define file for accessing signals

import json
import sys
import os
import argparse

parser = argparse.ArgumentParser()
parser.add_argument('-f', dest='signalFile', required=True)
parser.add_argument('-o', dest='outputFile', default='signalDef.h')

args = parser.parse_args()

with open(args.signalFile, 'r') as sigFp:
    signalJson = json.load(sigFp)

usedWidth = dict()
usedWidth['__BASE_OFF__'] = 0

endString = '0'
with open(args.outputFile, 'w') as oFp:
    for signal, width in sorted(signalJson['in_signals'].items()):
        if isinstance(width, int):
            usedWidth['__BASE_OFF__']  += width
        else:
            if not width in usedWidth:
                usedWidth[width] = 0
            usedWidth[width] += 1

        startString = ''

        #Format the define string
        for k, v in usedWidth.items():
            if(v == 0):
                continue

            if(startString):
                startString += ' + '

            if(k == '__BASE_OFF__'):
                startString += f'{v}'
            else:
                startString += f'{v}*({k})'

        oFp.write(f'`define DUT_SIG_{signal.upper()} [{startString} - 1 : {endString}]\n')
        endString = startString

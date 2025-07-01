# This script does basic sanity checks on the packet logs :)

import csv
import argparse
import sys
import os
import math
import json

parser = argparse.ArgumentParser()
parser.add_argument('-X', type=int, dest='X', default = 2)
parser.add_argument('-Y', type=int, dest='Y', default = 2)
parser.add_argument('--bp', dest='bp', action='store_true')
parser.add_argument('--simple', dest='simple', action='store_true')
parser.add_argument('-f', dest='logFile', default = "log.csv")

args = parser.parse_args()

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

sent = dict()
recv_south = dict()
recv_output = dict()
recv_VC = dict()
attempt_west = dict()
attempt_north = dict()
attempt_pe = dict()

logDict = {
    'S': sent,
    'RS': recv_south,
    'RO': recv_output,
    'RVC': recv_VC,
    'AW': attempt_west,
    'AN': attempt_north,
    'AP': attempt_pe,
}

stats = {
    'west_inputs': 0,
    'north_inputs': 0,
    'pe_inputs': 0,
    'west_to_e_cnt': 0,
    'west_to_s_cnt': 0,
    'pe_to_s_cnt': 0,
    'pe_to_e_cnt': 0,
    'n_to_s_cnt': 0,
    'avg_west_to_e_latency': 0,
    'avg_west_to_s_latency': 0,
    'avg_pe_to_s_latency': 0,
    'avg_pe_to_e_latency': 0,
    'avg_west_wait': 0,
    'avg_pe_wait': 0,
    'west_atmp_cnt': 0,
    'pe_atmp_cnt': 0,
    'totalCycles': 0,
}

def update_dict_avg(statsDict, avg_key, count_key, newElement):
    old = statsDict[avg_key]
    statsDict[count_key] += 1
    statsDict[avg_key] = old + (newElement - old)/(statsDict[count_key])

def main():
    # Processing packet logs... 
    with open(args.logFile) as f:
        for logType, time, pktId, X, Y, VC in csv.reader(f, delimiter=','):
            if(logType == 'A'): 
                continue
            
            VC_LOG = math.log2(int(VC)) if int(VC) > 0 else -1;
            packet = (int(time), int(X), int(Y), int(VC_LOG));
            stats["totalCycles"] = max(stats['totalCycles'], int(time))

            if(logType not in logDict):
                print("Unrecognized Log Type", file=sys.stderr)
                exit(1)
            else:
                logDict[logType][pktId] = packet;

    for pktId in sent:
        if (pktId not in logDict['RS']) and  (pktId not in logDict['RO']) and (pktId not in logDict['RVC']):
            print(f"lost packet pktId {pktId}")
            exit()
    
    X = int(args.X)
    Y = int(args.Y)
    for recv_type in ['RS', 'RO', 'RVC']:
        recv_buffer = logDict[recv_type]
        for pktId in recv_buffer:
            assert pktId in sent, f"Packet with id {pktId} that has not been sent was received at {X} {Y}"
            assert int(recv_buffer[pktId][0]) >= int(sent[pktId][0]), f"Packet {pktId} received on {recv_type} before it was sent, {recv_buffer[pktId][0]}, {sent[pktId][0]}"

            pktX = recv_buffer[pktId][1];
            pktY = recv_buffer[pktId][2];
            pktVC = recv_buffer[pktId][3];
            sendVC = sent[pktId][3];

            # Basic checks
            if(recv_type == 'RS'):
                assert pktX == X, f"Packet {pktId} received on south on column {X} when destined for column {pktX}"
                assert pktY != Y, f"Packet {pktId} received on south at pe ({X, Y}) when destined for ({pktX, pktY}). This packet should be on output not south"
            if(recv_type == 'RO'):
                assert pktX == X and pktY == Y, f"Packet {pktId} received on switch pe output at ({X}, {Y}) when destined for {pktX, pktY}"
            if(recv_type == 'RVC' and not args.simple):
                assert pktX != X, f"Packet {pktId} received on at west output when destined for same column {pktX, pktY}"
                assert args.bp or pktVC == sendVC, f"Packet {pktId} received on VC{pktVC} when sent on VC{sendVC}"

            time_diff = recv_buffer[pktId][0] - sent[pktId][0]
            # statistics for latency
            if(pktId.startswith("b0ba")): #sent from pe
                if(recv_type == 'RVC'):
                    update_dict_avg(stats, "avg_pe_to_e_latency", "pe_to_e_cnt", time_diff)
                else:
                    update_dict_avg(stats, "avg_pe_to_s_latency", "pe_to_s_cnt", time_diff)
            elif (pktId.startswith("cafe")): #sent from west
                if(recv_type == 'RVC'):
                    update_dict_avg(stats, "avg_west_to_e_latency", "west_to_e_cnt", time_diff)
                else:
                    update_dict_avg(stats, "avg_west_to_s_latency", "west_to_s_cnt", time_diff)
            else:
                stats["n_to_s_cnt"] += 1;
                #assert time_diff == 2, f"Unexpected: north to south took {time_diff} cycles, should be 2"

    # Calculating send wait times
    for pktId in sent:
        if(pktId.startswith("b0ba")): #sent from pe
            stats["pe_inputs"] += 1
            time_diff = sent[pktId][0] - attempt_pe[pktId][0]
            update_dict_avg(stats, "avg_pe_wait", "pe_atmp_cnt", time_diff)
        elif (pktId.startswith("cafe")): #sent from west
            stats["west_inputs"] += 1
            time_diff = sent[pktId][0] - attempt_west[pktId][0]
            update_dict_avg(stats, "avg_west_wait", "west_atmp_cnt", time_diff)
        else:
            stats["north_inputs"] += 1
            time_diff = sent[pktId][0] - attempt_north[pktId][0] 
            #assert time_diff == 0, "Unexpected: north to south input injection waited for {time_diff} cycles, should be 0"


    print(f"S Received: {len(recv_south)}")
    print(f"O Received: {len(recv_output)}")
    print(f"VC Received: {len(recv_VC)}")
    print(json.dumps(stats, indent=4, sort_keys=False))
    assert stats["west_to_e_cnt"] + stats["west_to_s_cnt"] == stats["west_inputs"], "lost packets on west input"
    assert stats["pe_to_e_cnt"] + stats["pe_to_s_cnt"] == stats["pe_inputs"], "lost packets on pe input"
    assert stats["n_to_s_cnt"]  == stats["north_inputs"], "lost packets on pe input"
    assert stats['west_inputs'] == 1023, "Unexpected number of west inputs"
    assert stats['north_inputs'] == 1023, "Unexpected number of north inputs"
    assert stats['pe_inputs'] == 1023, "Unexpected number of pe inputs"

try:
    main()
    print(ascii_thank)
except Exception as e:
    print(e)
    print(ascii_hisssss)


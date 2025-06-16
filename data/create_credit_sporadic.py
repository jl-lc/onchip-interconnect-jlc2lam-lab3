import csv
import json
import sys
import random
import math

def get_true_with_p(probability):
    return random.random() < probability;

with open("credit_pe_packets.dat", "w") as credit_fp, open("credit_w_packets.dat", "w") as w_fp, open("credit_n_packets.dat", "w") as n_fp:
    for i in range(1024):
        i_vc_target = random.randint(0,2)
        i_x = random.randint(0,3)
        i_y = random.randint(0,3)
        packet = (i_x << 5) | (i_y << 3) | (1 << i_vc_target);
        credit_fp.write(f"{packet:x}\n")

        w_vc_target = random.randint(0,2)
        w_x = random.randint(0,3)
        w_y = random.randint(0,3)
        packet = (w_x << 5) | (w_y << 3) | (1 << w_vc_target);
        w_fp.write(f"{packet:x}\n")

        n_fp.write(f"{random.randint(0,3):x}\n")

with open("credit_bp_sporadic.dat", "w") as bp_fp:
    for i in range(96):
        bp_fp.write("111\n")

    period = 128
    prob = 0.2
    for i in range(8092-96):
        period -= 1
        if(period == 0):
            period = 128
            prob = 0.35 if math.isclose(prob,0.2) else 0.2

        bp0 = '0' if get_true_with_p(prob) else '1'
        bp1 = '0' if get_true_with_p(prob) else '1'
        bp2 = '0' if get_true_with_p(prob) else '1'
        bp_fp.write(bp0+bp1+bp2+'\n')

# how often we try to inject at each point
with open("credit_rand_numbers.dat", "w") as rand_fp:
    for i in range(4096):
        rand_fp.write("1\n" if get_true_with_p(0.4) else "0\n")

    for i in range(96):
        rand_fp.write("1\n")

    for i in range(8092-4096-96):
        rand_fp.write("1\n" if get_true_with_p(0.4) else "0\n")

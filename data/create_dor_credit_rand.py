import csv
import json
import sys
import random

def dict_to_row(d, writer):
    row = []
    for a in ["e_b","i_v","i_vc_target","i_x","i_y", "n_v", "n_x", "n_y", "w_x", "w_y", "w_v"]:
        row.append(d[a])
    writer.writerow(row)

with open('dor_credit_stress.csv', "w") as fp:
    writer = csv.writer(fp)
    writer.writerow(["e_b","i_v","i_vc_target","i_x","i_y", "n_v", "n_x", "n_y", "w_x", "w_y", "w_v"])
    data = dict()
    data["n_x"] = 2;

    for i in range(1024):
        data["i_v"] = random.randint(0,1);
        data["i_vc_target"] = random.randint(0,2);
        data["i_x"] = random.randint(0,3);
        data["i_y"] = random.randint(0,3);

        data["n_y"] = random.randint(0,3);
        data["n_v"] = random.randint(0,1);

        data["e_b"] = random.randint(0,7);

        if(random.randint(0,2) == 0):
            data["w_v"] = 1 << random.randint(0,2);
        else:
            data["w_v"] = 0;

        data["w_x"] = random.randint(0,3);
        data["w_y"] = random.randint(0,3);
        dict_to_row(data, writer)

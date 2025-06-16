import csv
import json
import sys

# Assumes current X, Y are both 2
# these tests ensure that the vc channel selection is working properly
# First set, everything is deasserted except for inputs
# Next set is backpressuring the inputs ensure that inputs are not acked
# Third set is ensure that west always wins the east contention no matter if they are VC or not
# Lastly, input and west don't interfere with each other if not going to same direction

def dict_to_row(d, writer):
    row = []
    for a in ["e_b","i_v","i_vc_target","i_x","i_y", "n_v", "n_x", "n_y", "w_x", "w_y", "w_v"]:
        row.append(d[a])
    writer.writerow(row)

with open('dor_credit_basic.csv', "w") as fp:
    writer = csv.writer(fp)
    writer.writerow(["e_b","i_v","i_vc_target","i_x","i_y", "n_v", "n_x", "n_y", "w_x", "w_y", "w_v"])
    d = dict()
    for a in ["e_b","i_v","i_vc_target","i_x","i_y", "n_v", "n_x", "n_y", "w_x", "w_y", "w_v"]:
        d[a] = 0;

    # First set
    d["i_v"] = 1
    d["i_x"] = 3
    d["i_y"] = 3

    for i in range(3):
        d["i_vc_target"] = i
        dict_to_row(d, writer)

    # Second set
    for i in range(3):
        d["e_b"] = 1 << i;
        d["i_vc_target"] = i
        dict_to_row(d, writer)

    for i in range(3):
        d["e_b"] = 1 << ((i + 1) % 3);
        d["i_vc_target"] = i
        dict_to_row(d, writer)

    # Third set, ensure that west wins contention no matter what the vc is
    d["e_b"] = 0;
    for i in range(3):
        d["w_v"] = 1 << i;
        d["i_vc_target"] = i
        dict_to_row(d, writer)

    for i in range(3):
        d["w_v"] = 1 << ((i+1) % 3);
        d["i_vc_target"] = i
        dict_to_row(d, writer)

    # West wins south contention
    d["w_x"] = 2
    d["w_y"] = 2
    d["i_x"] = 2
    d["i_y"] = 2
    dict_to_row(d, writer)

    # Ensure that input goes to vc output if west input that wants it is backpressured
    d["w_x"] = 3
    d["w_y"] = 3
    d["i_x"] = 3
    d["i_y"] = 3
    for i in range(3):
        d["w_v"] = 1 << ((i+1) % 3);
        d["e_b"] = 1 << ((i+1) % 3);
        d["i_vc_target"] = i
        dict_to_row(d, writer)

    # Testing input and west don't compete when wanting different directions
    d["i_x"] = 2
    d["i_y"] = 2
    d["w_v"] = 1
    d["e_b"] = 0
    dict_to_row(d, writer)

    d["w_x"] = 2
    d["w_y"] = 2
    d["i_x"] = 3
    d["i_y"] = 3
    dict_to_row(d, writer)

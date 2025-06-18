## Lab 3: Design switch for unidirectional Torus NoC in Verilog targeting FPGAs and ASICs.
Deadline: July 5th 2025

## Getting Started
First, clone the git repository onto your home directory on the ECE lab server.

```zsh
mkdir -p $HOME/ece493t34-s25_onchip-interconnect/labs
cd $HOME/ece493t34-s25_onchip-interconnect/labs
git clone ist-git@git.uwaterloo.ca:ece493t34-s25_onchip-interconnect/labs/jlc2lam-lab3.git
cd jlc2lam-lab3
```

## Lab Objectives
The goal of this lab is to design a unidirectional Torus NoC switch in Verilog, simulate it, and compile it to an FPGA, ASIC, and ASIC+custom cell backends. Each switch has 5 ports $N$ $W$ $E$ $S$ $P$. Depending on the flavor, the routing crossbar can have variable inputs and outputs. The $S$ output is shared as a PE output $O$ port without creating a separate port. The switch will also have optional control signals like backpressure and credits where relevant.

The first objective is to design routing verilog with three flavors:
1. **Deflection Routing**: We want to design a routing scheme that routes packets without buffering. Packets arriving from $N$ always go $S$. Packets arriving from $W$ can go $E$ or $S$. Packets leaving a PE $P$ port can also go either $E$ or $S$. Packet from $N$ have highest priority, followed by packets from $W$, followed by those from the PE $P$ having the least priority. If the $S$ port is busy servicing a $N$ input, packets from $W$ wanting to go $S$ will have to deflect $E$. PE packets from $P$ will not even enter the NoC if the port there is contention. We use dimension-ordered routing.

![](img/deflection.png)

`dor.v`:

Inputs:

1. `n_v`: 1 bit input, north has valid data
2. `w_v`: 1 bit input, west has valid data
3. `i_v`: 1 bit input, PE has valid data
4. `n_x`, `n_y`: X_W and Y_W bit inputs, destination address from north packet
5. `w_x`, `w_y`: X_W and Y_W bit inputs, destination address from west packet
6. `i_x`, `i_y`: X_W and Y_W bit inputs, destination address from PE packet

Outputs:

7. `e_v`: 1 bit output, east has valid data
8. `s_v`: 1 bit output, south has valid data
9. `o_v`: 1 bit output, south port carries PE output
10. `w2e`: 1 bit output, mux-select for east port multiplexer
11. `n2s`: 1 bit output, mux-select for south port multiplexer
12. `w2s`: 1 bit output, mux-select for south port multiplexer
13. `i_ack`: 1 bit output, acknowledgement to PE port on consuming packet

The PE interface does have an implied handshake/backpressure through the use of `i_ack`.

2. **Backpressure**: We now want to design the routing logic in presence of backpressure. Unlike deflection routing, backpressure implies buffering. In our case, we use a lightweight shadow register as a buffer of depth=1. If backpressure is 0, packets can be routed on the link. If backpressure=1, that indicates that the link is busy or blocked and no more packets can be sent over the link. This is also called ON/OFF flow control as a single bit provides permission to send a packet. Since $N$ to $S$ packets always have priority there will be no backpressure in the vertical dimension. There will be backpressure seen by the $W$ port due to conflict on the $S$ port with the $N packets as well as back-propagated backpressure from $E$ port from downstream switches in the row. Shadow registers are managed in `shadow_reg.sv` which will be given to you.

![](img/backpressure.png)

`dor_bp.v`:

Inputs:

1. `n_v`: 1 bit input, north has valid data
2. `w_v`: 1 bit input, west has valid data
3. `i_v`: 1 bit input, PE has valid data
4. `n_x`, `n_y`: X_W and Y_W bit inputs, destination address from north packet
5. `w_x`, `w_y`: X_W and Y_W bit inputs, destination address from west packet
6. `i_x`, `i_y`: X_W and Y_W bit inputs, destination address from PE packet
7. `e_b`: 1 bit input, backpressure from east link
8. `s_b`: 1 bit input, backpressure from south link
9. `client_b`: 1 bit input, backpressure from client

Outputs:

8. `e_v`: 1 bit output, east has valid data
9. `s_v`: 1 bit output, south has valid data
10. `o_v`: 1 bit output, south port carries PE output
11. `w_b`: 1 bit output, backpressure to west link
12. `n_b`: 1 bit output, backpressure to north link
12. `w2e`: 1 bit output, mux-select for east port multiplexer
13. `n2s`: 1 bit output, mux-select for south port multiplexer
14. `w2s`: 1 bit output, mux-select for south port multiplexer
15. `i_ack`: 1 bit output, acknowledgement to PE port on consuming packet

As before, the PE interface does have an implied handshake/backpressure through the use of `i_ack`.

3. **Credits**: Unlike backpressure-based flow control, credit-based flow
   control works with FIFOs (instead of 1-deep shadow registers) and
   communicates empty FIFO capacity rather than a single bit ON/OFF
   backpressure. In on-chip scenarios with pipelined links, credit-based flow
   control works better than backpressure as the sender has a better idea of
   downstream FIFO capacity. It also enables adaptive routing algorithms that
   steer packets in different directions based on which FIFO is more empty. Of
   course, for our Torus NoC this new freedom is not necessary, but the credits
   still help keep the link occupied without the need to sacrifice excessive
   FIFO capacity for pipelining and staleness of control signals. Credit
   generation and consumption in managed in `credit_bp_tx.sv` and
   `credit_bp_rx.sv` and will be supplied to you. **Do not change VCs in the
   switch. All incoming packets must leave on the same VC they arrive.**

![](img/credits.png)

`dor_credits.v`:

Inputs:

1. `n_v`: 1 bit input, north has valid data
2. `w_v`: 1 bit input, west has valid data
3. `i_v`: 1 bit input, PE has valid data
4. `n_x`, `n_y`: X_W and Y_W bit inputs, destination address from north packet
5. `w_x`, `w_y`: X_W and Y_W bit inputs, destination address from west packet
6. `i_x`, `i_y`: X_W and Y_W bit inputs, destination address from PE packet
7. `i_vc`: VC_W bit input, indicates which VC the packet belongs to. This is absnet in W and N ports as the credit_bp_rx logic pre-selects your VC for you. In practice this will also be exposed to the dor logic.
8. `e_b`: 1 bit input, credits from east output (typically this will be the entire C-bit credit count, but we do not need it here), functionally same as backpressure
9. `s_b`: 1 bit input, credits from south output (typically this will be the entire C-bit credit count, but we do not need it here)
10. `client_b`: 1 bit input, backpressure from client

Outputs:

11. `e_v`: 1 bit output, east has valid data
12. `s_v`: 1 bit output, south has valid data
13. `o_v`: 1 bit output, output data is valid
14. `w_b`: 1 bit output, backpressure to credit_bp_rx unit. This gets converted into a credit grant to west input hidden inside the SystemVerilog interface later.
15. `n_b`: 1 bit output, backpressure to north credit_bp_rx unit. This gets converted into a credit grant to north input hidden inside the SystemVerilog interface later.
16. `w2e`: 1 bit output, mux-select for east port multiplexer
17. `n2s`: 1 bit output, mux-select for south port multiplexer
18. `w2s`: 1 bit output, mux-select for south port multiplexer
19. `i_ack`: 1 bit output, acknowledgement to PE port on consuming packet

As before, the PE interface does have an implied handshake/backpressure through the use of `i_ack`. For coherence, we may have to revisit this inteface.

Implement three files `dor.v`, `dor_bp.v`, and `dor_credits.v`. Each Verilog file has an accompanying testbench to check functional correctness.

```zsh
$ make run TEST=dor
$ make run TEST=dor_bp
$ make run TEST=dor_credit
```

Next, assemble the `crossbar.v` from Lab1 and your routing logic `dor_*.v` from this lab to generate `torus_switch.sv`, `torus_switch_bp.sv`, and `torus_switch_credit.sv`. Each Verilog file has an accompanying testbench to check functionality and correctness.

```zsh
$ make run TEST=torus_switch
$ make run TEST=torus_switch_bp
$ make run TEST=torus_switch_credit
```

Next, check your FPGA mapping with
```zsh
$ make fpga
```

For standard-cell ASIC flow, check
```zsh
$ make synth-asic
$ make par-asic
```

For custom-cell ASIC flow, please export your Lab1 crossbar cell using
`liberate.sh` and `lef.sh` from the `fullcustom-impl` manual. You have to run
those two scripts in the Lab1 folder. Then copy over the
`crossbar_*.db` files and `crossbar.lef` file to this repository (4 files total).

```zsh
$ make synth-asic-custom-cell
$ make par-asic-custom-cell
```

## Submission

Finally, to run all tests and view your final grade, run `./grade.sh`. The grade
will be calculated and stored in `grade.csv`. The grade you see will be the
autograder output as well.

To submit your code please run the following.
```zsh
$ git commit -a -m 'the content of this message does not matter'
$ git push origin master
```

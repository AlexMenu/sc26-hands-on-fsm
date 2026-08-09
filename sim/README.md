# sim

Simulation working directory for the FSM hands-on session. Run the command
below from here.

## touch_lamp_ctrl

Builds your design and the self-checking testbench, then runs the
simulation:

    iverilog -g2012 -o sim_touch ../src/touch_lamp_ctrl.sv ../tb/tb_touch_lamp_ctrl.sv
    vvp sim_touch

You'll see a `PASS`/`FAIL` line per check, ending in either
`ALL TESTS PASSED` or a failure count.

This also writes `touch_lamp.vcd` in this directory (a waveform trace of
the whole run) -- open it with `gtkwave touch_lamp.vcd`, see the top-level
README's "Bonus: visualize the waveform" section.

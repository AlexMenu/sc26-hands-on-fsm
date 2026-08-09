# FSM hands-on: a capacitive touch lamp controller

## Overview

One exercise: design the controller for a capacitive touch lamp. Each touch
cycles the lamp through four brightness levels and then wraps back to off:

```
OFF -> I1 -> I2 -> I3 -> OFF -> ...
```

## Prerequisites

- [Icarus Verilog](https://steveicarus.github.io/iverilog/) (`iverilog`/`vvp`), supporting `-g2012`

## Structure

```
src/      SystemVerilog modules
  touch_lamp_ctrl.sv           <- Exercise: module to implement (TODO inside)
  touch_lamp_ctrl_solution.sv   reference solution (instructor branch only)

tb/       SystemVerilog testbenches
  tb_touch_lamp_ctrl.sv        self-checking testbench, given as-is

sim/      simulation working directory -- run iverilog/vvp from here
          (see sim/README.md)

00_instructor_lesson_plan.md   instructor-only timing/notes for running the session
```

## The circuit

You're designing the controller for a capacitive touch lamp. The lamp
hardware takes a 3-bit intensity code, at most one bit driven high at a
time:

| State | `lamp_level` |
|---|---|
| OFF | `3'b000` |
| I1  | `3'b001` |
| I2  | `3'b010` |
| I3  | `3'b100` |

**The touch signal you're given (`touch_pulse_i`) is high for exactly one
clock cycle each time the pad is touched.** You don't need to worry about
debouncing or edge detection, you can treat every `touch_pulse_i = 1` as
exactly one advance to the next state.

## Interface

```systemverilog
module touch_lamp_ctrl (
    input  logic       clk,
    input  logic       rst_n,
    input  logic       touch_pulse_i,
    output logic [2:0] lamp_level_o
);
```

On reset, the lamp must go to `OFF`.

## Your task

Open `src/touch_lamp_ctrl.sv`. There are four `TODO`s:

1. Define the state enum.
2. Write the sequential process: on each clock edge, `state_q` becomes `state_n`; on reset, `state_q` becomes `OFF`.
3. Write the combinational next-state logic: from each state, if `touch_pulse_i` is high, advance to the next state in the cycle (wrapping `I3 -> OFF`); otherwise stay put.
4. Assign `lamp_level_o` from `state_q`.

You do **not** need to write a testbench, `tb/tb_touch_lamp_ctrl.sv` is provided and will self-check your design.

## Running it

From `sim/`:

```bash
iverilog -g2012 -o sim_touch ../src/touch_lamp_ctrl.sv ../tb/tb_touch_lamp_ctrl.sv
vvp sim_touch
```

This builds your design and the testbench with Icarus Verilog and runs the simulation. You'll see a `PASS`/`FAIL` line per check, ending in either `ALL TESTS PASSED` or a failure count.

## Bonus: visualize the waveform

Running the testbench also produces `sim/touch_lamp.vcd`, a waveform trace
of every signal across the whole test sequence.

### Option A — GTKWave

Open it directly (still in `sim/`):

```bash
gtkwave touch_lamp.vcd
```

Add `clk`, `rst_n`, `touch_pulse_i`, and `lamp_level_o` to the waveform
view, then zoom to fit. Confirm for yourself:

- `lamp_level_o` only ever changes on a `clk` rising edge, never
  combinationally with `touch_pulse_i`.
- Each `touch_pulse_i` pulse (1 cycle high) advances `lamp_level_o` exactly
  one step in the `OFF -> I1 -> I2 -> I3 -> OFF` cycle, visible starting
  the next clock period.
- Driving `rst_n` low for at least one full cycle always forces
  `lamp_level_o` back to `000`, regardless of the state beforehand.

### Option B — WaveDrom (no install needed)

Using the VCD (or the `PASS`/`FAIL` log) as ground truth, hand-draw the
waveform for one full `OFF -> I1 -> I2 -> I3 -> OFF` cycle as a
[WaveDrom](https://wavedrom.live) diagram: one lane each for `clk`,
`rst_n`, `touch_pulse_i`, `lamp_level_o`. This is a good check of whether
you actually understand the timing, not just whether the testbench
passed — pay particular attention to getting the one-cycle delay between a
`touch_pulse_i` pulse and the resulting `lamp_level_o` change right.

// touch_lamp_ctrl.sv
// Fill in the four TODOs. Do not change the module port list.

module touch_lamp_ctrl (
  input  logic       clk,
  input  logic       rst_n,
  input  logic       touch_pulse_i,
  output logic [2:0] lamp_level_o
);

  // TODO 1: define the state enum.
  // typedef enum logic [2:0] {} state_e;

  // state_e state_q, state_n;

  // TODO 2: define the sequential process for the FSM internal state.


  // TODO 3: define the combinational next-state logic.
  // Default: stay in the current state.
  // On touch_pulse, advance to the next state in the cycle, wrapping I3 -> OFF.

  // TODO 4: define the output logic.
  // lamp_level control signal, all-zero for OFF, bit i set to one for intensity level i

  assign lamp_level_o = 3'b000;

endmodule

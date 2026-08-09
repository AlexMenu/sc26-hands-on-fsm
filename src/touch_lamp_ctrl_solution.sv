// touch_lamp_ctrl_solution.sv
// Reference solution -- instructor use only, do not hand out before the exercise.

module touch_lamp_ctrl (
  input  logic       clk,
  input  logic       rst_n,
  input  logic       touch_pulse_i,
  output logic [2:0] lamp_level_o
);

  typedef enum logic [2:0] {
    OFF = 3'b000,
    I1  = 3'b001,
    I2  = 3'b010,
    I3  = 3'b100
  } state_e;

  state_e state_q, state_n;

  always_ff @(posedge clk) begin
    if (!rst_n) state_q <= OFF;
    else        state_q <= state_n;
  end

  always_comb begin
    state_n = state_q;
    case (state_q)
      OFF:     if (touch_pulse_i) state_n = I1;
      I1:      if (touch_pulse_i) state_n = I2;
      I2:      if (touch_pulse_i) state_n = I3;
      I3:      if (touch_pulse_i) state_n = OFF;
      default: state_n = OFF;
    endcase
  end

  assign lamp_level_o = state_q;

endmodule

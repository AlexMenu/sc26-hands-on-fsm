module tb;

  logic       clk = 0;
  logic       rst_n;
  logic       touch_pulse_i;
  logic [2:0] lamp_level_o;

  touch_lamp_ctrl dut (
    .clk          (clk),
    .rst_n        (rst_n),
    .touch_pulse_i(touch_pulse_i),
    .lamp_level_o (lamp_level_o)
  );

  always #5 clk = ~clk;

  initial begin
    $dumpfile("touch_lamp.vcd");
    $dumpvars(0, tb);
  end

  int errors = 0;

  task automatic pulse_touch();
    touch_pulse_i = 1'b1;
    @(posedge clk);
    touch_pulse_i = 1'b0;
  endtask

  task automatic check(input logic [2:0] expected, input string msg);
    if (lamp_level_o !== expected) begin
      $display("FAIL: %s - expected %b got %b at time %0t", msg, expected, lamp_level_o, $time);
      errors++;
    end else begin
      $display("PASS: %s - lamp_level_o=%b", msg, lamp_level_o);
    end
  endtask

  initial begin
    touch_pulse_i = 0;
    rst_n = 0;
    repeat (2) @(posedge clk);
    rst_n = 1;
    @(posedge clk);
    check(3'b000, "after reset, lamp should be OFF");

    pulse_touch();
    @(posedge clk);
    check(3'b001, "one touch -> I1");
    pulse_touch();
    @(posedge clk);
    check(3'b010, "two touches -> I2");
    pulse_touch();
    @(posedge clk);
    check(3'b100, "three touches -> I3");
    pulse_touch();
    @(posedge clk);
    check(3'b000, "fourth touch wraps I3 -> OFF");

    @(posedge clk);
    check(3'b000, "no touch, state holds at OFF");
    @(posedge clk);
    check(3'b000, "still holding at OFF");

    pulse_touch();
    @(posedge clk);
    check(3'b001, "one touch from OFF -> I1");
    rst_n = 0;
    repeat (2) @(posedge clk);
    rst_n = 1;
    @(posedge clk);
    check(3'b000, "reset from I1 returns to OFF");

    if (errors == 0) $display("ALL TESTS PASSED");
    else $display("%0d TEST(S) FAILED", errors);

    $finish;
  end

endmodule

// Parameterized Countdown Timer
module simple_timer #(
  parameter WIDTH = 8
)(
  input  wire              clk,
  input  wire              rst,
  input  wire              start,
  input  wire [WIDTH-1:0]  load_val,
  output reg               done
);
  reg [WIDTH-1:0] count;
  reg             running;

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      count   <= 0;
      done    <= 0;
      running <= 0;
    end
    else if (start && !running) begin
      count   <= load_val;
      running <= 1;
      done    <= 0;
    end
    else if (running) begin
      if (count == 0) begin
        done    <= 1;
        running <= 0;
      end else begin
        count <= count - 1;
        done  <= 0;
      end
    end
  end
endmodule

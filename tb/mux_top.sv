import uvm_pkg::*;
`include "uvm_macros.svh"

`include "mux_if.sv"
`include "mux_seq_item.sv"
`include "mux_sequence.sv"
`include "mux_driver.sv"
`include "mux_monitor.sv"
`include "mux_sequencer.sv"
`include "mux_agent.sv"
`include "mux_scoreboard.sv"
`include "mux_env.sv"
`include "mux_test.sv"

module mux_top;

    mux_if vif(); 

    Mux dut(
      	.d   (vif.d),
        .sel (vif.sel),
        .out (vif.out)
    );

    initial begin
        uvm_config_db#(virtual mux_if)::set(null, "*", "vif", vif);
        run_test("mux_test");
    end
  	initial begin
      $dumpfile("wave.vcd");
      $dumpvars;
    end
endmodule

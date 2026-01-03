import uvm_pkg::*;
`include "uvm_macros.svh"

class mux_scoreboard extends uvm_component;
  `uvm_component_utils(mux_scoreboard)

    uvm_analysis_imp#(mux_seq_item, mux_scoreboard) imp;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        imp = new("imp", this);
    endfunction

    function void write(mux_seq_item item);
        logic expected;
        expected = item.d[item.sel];
        if(expected !== item.out) begin
            `uvm_error("SCOREBOARD", $sformatf("Mismatch detected: d=%0h, sel=%0h, expected out=%0h, actual out=%0h",
                        item.d, item.sel, expected, item.out))
        end
        else begin
            `uvm_info("SCOREBOARD", $sformatf("Match: d=%0h, sel=%0h, out=%0h",
                        item.d, item.sel, item.out), UVM_LOW)
        end
    endfunction
endclass
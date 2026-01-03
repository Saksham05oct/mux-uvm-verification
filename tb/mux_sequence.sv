import uvm_pkg::*;
`include "uvm_macros.svh"

class mux_sequence extends uvm_sequence#(mux_seq_item);
    `uvm_object_utils(mux_sequence)

    function new(string name = "mux_sequence");
        super.new(name);
    endfunction

    task body();
        mux_seq_item req;
        repeat(10) begin
            req = mux_seq_item::type_id::create("req");
            start_item(req);
          	assert(req.randomize());
            finish_item(req);
        end
    endtask
endclass
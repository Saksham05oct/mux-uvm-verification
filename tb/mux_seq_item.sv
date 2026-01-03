import uvm_pkg::*;
`include "uvm_macros.svh"

class mux_seq_item extends uvm_sequence_item;
    `uvm_object_utils(mux_seq_item)

    rand logic [3:0] d;
    rand logic [1:0] sel;
    logic out;

    function new(string name = "mux_seq_item");
        super.new(name);
    endfunction
endclass
class mux_driver extends uvm_driver#(mux_seq_item);
    `uvm_component_utils(mux_driver)

    virtual mux_if vif;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual mux_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("DRV", "Virtual interface not found")
        end
    endfunction

    task run_phase(uvm_phase phase);
        mux_seq_item tr;
        forever begin
            seq_item_port.get_next_item(tr);
            vif.d   = tr.d;
            vif.sel = tr.sel;
            seq_item_port.item_done();
          	#1;
        end
    endtask
endclass

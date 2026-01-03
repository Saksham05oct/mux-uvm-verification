class mux_monitor extends uvm_monitor;
    `uvm_component_utils(mux_monitor)

    virtual mux_if vif;
    uvm_analysis_port#(mux_seq_item) ap;

    function new(string name, uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual mux_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("MON", "Virtual interface not found")
        end
    endfunction

    task run_phase(uvm_phase phase);
        mux_seq_item item;
        forever begin
            item = mux_seq_item::type_id::create("item");
            item.d   = vif.d;
            item.sel = vif.sel;
            item.out = vif.out;
            ap.write(item);
          	#1;
        end
    endtask
endclass

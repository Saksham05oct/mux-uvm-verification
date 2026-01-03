class mux_test extends uvm_test;
  `uvm_component_utils(mux_test)

  mux_env env;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = mux_env::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    mux_sequence seq;
    phase.raise_objection(this);
    seq = mux_sequence::type_id::create("seq");
    seq.start(env.agent.seqr);
    #100;
    phase.drop_objection(this);
  endtask
endclass
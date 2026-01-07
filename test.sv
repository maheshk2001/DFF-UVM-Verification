class test extends uvm_test;

    `uvm_component_utils(test)

    env dff_env;
    dffsequence simple;

    function new(string path = "test", uvm_component parent);
        super.new(path, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        dff_env = env::type_id::create("dff_env", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
        simple = dffsequence::type_id::create("simple");
        simple.start(dff_env.dff_agent.dff_sequencer);
        phase.drop_objection(this);
    endtask

endclass

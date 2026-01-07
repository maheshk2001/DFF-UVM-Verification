class agent extends uvm_agent;

    `uvm_component_utils(agent)

    driver dff_driver;
    monitor dff_monitor;
    dsequencer dff_sequencer;

    function new(string path = "agent", uvm_component parent);
        super.new(path, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        dff_sequencer = dsequencer::type_id::create("dff_sequencer", this);
        dff_driver = driver::type_id::create("dff_driver", this);
        dff_monitor = monitor::type_id::create("dff_monitor", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        dff_driver.seq_item_port.connect(dff_sequencer.seq_item_export);
    endfunction

endclass

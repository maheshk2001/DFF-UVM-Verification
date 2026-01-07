class dsequencer extends uvm_sequencer#(sequence_item);

    `uvm_component_utils(dsequencer)

    function new(string path = "dsequencer", uvm_component parent);
        super.new(path, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

endclass

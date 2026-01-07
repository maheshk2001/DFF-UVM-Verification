class env extends uvm_env;

    `uvm_component_utils(env)

    agent dff_agent;
    scoreboard dff_scoreboard;

    function new(string path = "env", uvm_component parent);
        super.new(path, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        dff_agent = agent::type_id::create("dff_agent", this);
        dff_scoreboard = scoreboard::type_id::create("dff_scoreboard", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        dff_agent.dff_monitor.monitor_ap.connect(dff_scoreboard.scoreboard_ap);
    endfunction

endclass

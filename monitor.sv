class monitor extends uvm_monitor;

    `uvm_component_utils(monitor)

    uvm_analysis_port#(sequence_item) monitor_ap;
    sequence_item monitor_item;
    virtual dif monitor_interface;
    string component_name;

    function new(string path = "monitor", uvm_component parent);
        super.new(path, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        component_name = "MON";
        monitor_ap = new("monitor_ap", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        if (!uvm_config_db#(virtual dif)::get(this, "", "Virtual_Interface", monitor_interface)) begin
            `uvm_error(component_name, "Unable to connect Virtual Interface.")
        end
    endfunction

    task run_phase(uvm_phase phase);
        forever begin
            @(posedge monitor_interface.clk);
            #1;
            monitor_item = sequence_item::type_id::create("monitor_item");
            monitor_item.rst = monitor_interface.rst;
            monitor_item.in = monitor_interface.in;
            monitor_item.out = monitor_interface.out;
            monitor_item.displaydff(component_name);
            monitor_ap.write(monitor_item);
        end
    endtask

endclass

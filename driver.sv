class driver extends uvm_driver#(sequence_item);

    `uvm_component_utils(driver)

    virtual dif driver_interface;
    sequence_item item;
    string component_name;

    function new(string path = "driver", uvm_component parent);
        super.new(path, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        component_name = "DRV";
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        if (!uvm_config_db#(virtual dif)::get(this, "", "Virtual_Interface", driver_interface)) begin
            `uvm_error(component_name, "Unable to connect Virtual Interface.")
        end
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);

        forever begin
            item = sequence_item::type_id::create("item");
            seq_item_port.get_next_item(item);
            item.displaydff(component_name);
            drivedff(item);
            seq_item_port.item_done();
        end
    endtask

    task drivedff(sequence_item drive_item);
        @(posedge driver_interface.clk)
            driver_interface.rst <= drive_item.rst;
            driver_interface.in <= drive_item.in;
    endtask

endclass

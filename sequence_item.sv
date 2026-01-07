class sequence_item extends uvm_sequence_item;

    rand logic rst;
    rand logic in;
    logic out;

    function new(string path = "sequence_item");
        super.new(path);
    endfunction

    `uvm_object_utils_begin(sequence_item)
    `uvm_field_int(rst, UVM_DEFAULT);
    `uvm_field_int(in, UVM_DEFAULT);
    `uvm_object_utils_end

    constraint rst_d { rst dist {1:=1, 0:=999}; }
    constraint in_d { in dist {1:=60, 0:=40}; }

    function void displaydff(string component);
        `uvm_info(component, $sformatf("Rst:%0b - In:%0b", rst, in), UVM_NONE)

        if (component == "MON") begin
            `uvm_info(component, $sformatf("Out:%0b", out), UVM_NONE)
        end
    endfunction

endclass

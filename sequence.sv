class dffsequence extends uvm_sequence#(sequence_item);

    `uvm_object_utils(dffsequence)

    function new(string path = "dffsequence");
        super.new(path);
    endfunction

    task body();
        sequence_item item;
        
        // Reset phase - assert reset first
        item = sequence_item::type_id::create("dffsequence");
        item.rst = 1'b1;
        item.in = 1'b0;
        start_item(item);
        finish_item(item);
        
        // Reset for 5 cycles
        repeat(4) begin
            item = sequence_item::type_id::create("dffsequence");
            item.rst = 1'b1;
            item.in = 1'b0;
            start_item(item);
            finish_item(item);
        end
        
        // Release reset
        item = sequence_item::type_id::create("dffsequence");
        item.rst = 1'b0;
        item.in = 1'b0;
        start_item(item);
        finish_item(item);
        
        // Now run random stimulus
        repeat(140) begin
            item = sequence_item::type_id::create("dffsequence");
            assert (item.randomize())
            else
                `uvm_error("Sequence", "Randomization Failed.");
            start_item(item);
            finish_item(item);
        end
    endtask

endclass

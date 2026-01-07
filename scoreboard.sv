class scoreboard extends uvm_scoreboard;

    `uvm_component_utils(scoreboard)

    uvm_analysis_imp#(sequence_item, scoreboard) scoreboard_ap;

    logic prev_rst;
    logic prev_in;
    logic expected;
    bit pf_bit;

    int test_count;
    int test_pass;
    int test_fail;

    function new(string path = "scoreboard", uvm_component parent);
        super.new(path, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        scoreboard_ap = new("scoreboard_ap", this);

        test_count = 0;
        test_pass = 0;
        test_fail = 0;

        prev_rst = 1'b0;
        prev_in = 1'b0;
        expected = 1'b0;
        pf_bit = 1'b0;
    endfunction

    function void write(sequence_item item);
        // Skip first transaction to establish baseline
        if (test_count == 0) begin
            prev_rst = item.rst;
            prev_in = item.in;
            test_count++;
            return;
        end

        // Calculate expected output based on PREVIOUS cycle's reset
        if (prev_rst == 1'b1)
            expected = 1'b0;
        else
            expected = prev_in;

        // Compare current output with expected
        if (item.out === expected) begin
            test_pass++;
            pf_bit = 1'b1;
        end else begin
            test_fail++;
            pf_bit = 1'b0;
        end

        // Log results
        case (pf_bit)
            1'b0: `uvm_info("SCO",
                    $sformatf("FAIL - Cycle#:%0d, prev_rst:%0b prev_in:%0b out:%0b expected:%0b",
                              test_count, prev_rst, prev_in, item.out, expected),
                    UVM_NONE)
            1'b1: `uvm_info("SCO",
                    $sformatf("PASS - Cycle#:%0d, prev_rst:%0b prev_in:%0b out:%0b",
                              test_count, prev_rst, prev_in, item.out),
                    UVM_NONE)
        endcase

        // Update history for next comparison
        prev_rst = item.rst;
        prev_in = item.in;

        test_count++;
    endfunction

    function void report_phase(uvm_phase phase);
        `uvm_info("SCO", $sformatf("Test Count:%0d", test_count), UVM_NONE)
        `uvm_info("SCO", $sformatf("Pass Count:%0d", test_pass), UVM_NONE)
        `uvm_info("SCO", $sformatf("Fail Count:%0d", test_fail), UVM_NONE)
    endfunction

endclass

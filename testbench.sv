`include "uvm_macros.svh"
`include "interface.sv"
`include "package.sv"

import uvm_pkg::*;
import dff_pkg::*;

module tb_top;

    bit clk;

    initial clk = 0;
    always #5 clk = ~clk;

    dif vif(clk);

    dff dut(
        .clk(vif.clk),
        .reset(vif.rst),
        .in(vif.in),
        .out(vif.out)
    );

    initial begin
        uvm_config_db#(virtual dif)::set(null, "*", "Virtual_Interface", vif);
        run_test("test");
    end

     initial begin
  		$dumpfile("dump.vcd"); $dumpvars;
    end
  

endmodule

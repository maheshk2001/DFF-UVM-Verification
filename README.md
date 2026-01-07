# DFF UVM Testbench

A comprehensive UVM (Universal Verification Methodology) testbench for verifying a D Flip-Flop (DFF) design in SystemVerilog.

## Project Overview

This project implements a complete UVM-based verification environment for testing a D Flip-Flop digital circuit. The testbench uses industry-standard UVM practices to ensure comprehensive verification coverage.

## File Structure

- **design.sv** - D Flip-Flop RTL design module
- **interface.sv** - SystemVerilog interface definition
- **package.sv** - UVM package and type definitions
- **sequence_item.sv** - UVM sequence item (transaction)
- **sequence.sv** - UVM sequence for generating test stimuli
- **sequencer.sv** - UVM sequencer
- **driver.sv** - UVM driver for applying stimulus to DUT
- **monitor.sv** - UVM monitor for observing DUT outputs
- **agent.sv** - UVM agent combining sequencer, driver, and monitor
- **scoreboard.sv** - UVM scoreboard for functional verification
- **environment.sv** - UVM environment containing agents and scoreboard
- **test.sv** - UVM test cases
- **testbench.sv** - Top-level testbench module

## Features

- Complete UVM verification framework
- Functional coverage collection
- Automated checking through scoreboard
- D Flip-Flop with reset and clock signals
- Input/output stimulus generation and monitoring

## Output

Simulation results and UVM messages in the terminal are logged to the output.log file after simulation execution.

## License

MIT License

Copyright (c) 2026 Mahesh Kaushik Srihasam

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

## Authors

**Mahesh Kaushik Srihasam**


**Last Updated**: January 2026  
**Status**: Complete and Verified  
**Simulation Tools Tested**: Xilinx Vivado, VCS(EDA_Playground).

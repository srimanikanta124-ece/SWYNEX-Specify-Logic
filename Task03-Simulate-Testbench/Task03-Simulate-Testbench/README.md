# Task 03 - Simulate Testbench

## Project
Digital controller (simulated project)

## Objective
Simulate the Verilog design from Task 2 using a self-checking testbench and verify all 16 input combinations.

## Files
- `digital_controller.v` - design under test (DUT) from Task 2
- `tb_digital_controller.v` - self-checking testbench
- `simulation_log.txt` - simulation output log
- `validation.csv` - expected vs observed results
- `waveform.png` - waveform-style result diagram

## Logic under test
`output_data = (~reset) & enable & input_a & input_b`

Output is 1 only for reset=0, enable=1, input_a=1, input_b=1 (case T08).

## How to run
Using Icarus Verilog:
```
iverilog -o sim digital_controller.v tb_digital_controller.v
vvp sim
```
The same two files can be run in any Verilog simulator (ModelSim, Vivado, EDA Playground).

## Assumptions and decisions
- Combinational design, so no clock is used. Each test case is held for 10 ns.
- Inputs are applied in binary order T01 to T16, matching practice-data.csv.
- Expected output is calculated inside the testbench and compared automatically (self-checking), so PASS/FAIL does not depend on manual reading.
- Only the supplied practice data was used. No real client data, credentials, or personal information is included.

## Result
16 / 16 test cases PASS, 0 FAIL. See `simulation_log.txt` and `validation.csv`.

## Limitations
- Simulation checks functional behaviour only. Timing, synthesis, and hardware testing are outside this task.
- The design is combinational; clock and sequential behaviour are not covered.

# Task 2 - Write Verilog
## Digital Controller (Simulated)

**Name:** PITTALA SRI MANIKANTA  
**Intern ID:** SWX-APP-2026-901E2  
**Internship:** VLSI Design Internship - SWYNEX Technologies

## Objective
Write Verilog RTL for the digital controller logic specified in Task 1, record assumptions and decisions, and demonstrate the result.

## Inputs / Outputs
Inputs: `rst, start, stop, sensor`  
Outputs: `motor, alarm, ready`

## Verilog Code
```verilog
// Task 2 - Write Verilog
// Project: Digital Controller (Simulated)
// Name: PITTALA SRI MANIKANTA
// Intern ID: SWX-APP-2026-901E2
// SWYNEX Technologies - VLSI Design Internship

module digital_controller (
    input  wire rst,
    input  wire start,
    input  wire stop,
    input  wire sensor,
    output wire motor,
    output wire alarm,
    output wire ready
);
    // Priority: RST > Sensor Fault > STOP > START
    assign motor = (~rst) & start & (~stop) & sensor;
    assign alarm = (~rst) & (~sensor);
    assign ready = (~rst) & sensor;
endmodule

```

## Logic
- MOTOR = ~RST & START & ~STOP & SENSOR
- ALARM = ~RST & ~SENSOR
- READY = ~RST & SENSOR
- Priority: RST > Sensor Fault > STOP > START

## Assumptions and Decisions
1. Combinational RTL using continuous assign statements.
2. Active-high signals.
3. Reset and sensor fault are safety conditions, motor is OFF.
4. Stop overrides Start.
5. Only supplied/simulated inputs are used.

## Validation
All 16 input combinations checked in validation.csv. Result: PASS. See simulation_output.txt.

## Limitations
No clock/FSM in this task. Testbench simulation is covered in Task 3. Synthesis timing not included.

## Files
- README.md
- digital_controller.v
- Task2_Report.pdf
- validation.csv
- simulation_output.txt

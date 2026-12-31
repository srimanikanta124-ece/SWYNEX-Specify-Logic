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

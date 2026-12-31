# SWYNEX VLSI Design Internship – Task 01: Specify Logic

## Project overview
This repository contains my working deliverables for the simulated digital-controller logic specification task.

## Objective
Create a truth table from the supplied practice data and document the logic, clock/reset assumptions, validation cases, workflow, and limitations.

## Logic derived from the supplied practice data
The supplied 16 records indicate that the output is 1 only when:
- `reset = 0`
- `enable = 1`
- `input_a = 1`
- `input_b = 1`

Boolean expression:

`Y = NOT(reset) AND enable AND input_a AND input_b`

This expression matches all 16 `expected_output` values in the supplied practice data.

## Files
- `practice-data.csv` – original supplied practice input (16 records).
- `data-dictionary.csv` – supplied field descriptions.
- `SWYNEX_Task01_Workbook.xlsx` – truth table, validation, assumptions, and README sheets.
- `SWYNEX_Task01_Report.pdf` – short task report.

## Clock and reset assumptions
- Reset is treated as active-high: `reset = 1` forces output `Y = 0`.
- Proposed timing assumption: reset is synchronous and sampled on the rising edge of a single clock.
- Inputs are assumed to be sampled on the rising edge.
- The source files do not specify clock frequency or reset timing. These are documented assumptions, not facts from the dataset.
- No state/history fields are supplied, so this is a single-cycle logic specification rather than a complete state-machine implementation.

## Validation
The workbook includes:
1. A normal valid input case.
2. A missing-input case.
3. A non-binary input constraint-violation case.

The missing and invalid-input cases are treated as rejected/`INVALID`; they are not silently converted to zero. These are documented validation-rule examples, not hardware test evidence. Do not describe them as physical hardware tests.

## Tools and workflow
The working output is organized in an Excel workbook and PDF report. The workbook can be opened with Microsoft Excel or Google Sheets. Preserve the original supplied CSV inputs and identify any additional examples as synthetic.

## Limitations
This is a simulated practice exercise, not a real client design or hardware implementation. Clock frequency, timing constraints, and reset timing are not defined in the supplied source data. Confirm assumptions with the task reviewer if needed.

## Submission note
Review all files and ensure the repository is public or otherwise accessible to the reviewer before sharing the URL. Add genuine screenshots or logs only if you actually perform the corresponding validation.

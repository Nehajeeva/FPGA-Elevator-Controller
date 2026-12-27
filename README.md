# FPGA-Elevator-Controller
## 1. Project Overview

This project implements a **4-Floor Elevator Control System** using Verilog HDL and a Finite State Machine (FSM).
The system controls elevator movement between four floors based on the requested floor. It supports upward movement, downward movement, door opening, and door closing.

The design is simulated and implemented on an FPGA development board using Xilinx Vivado.

## 2. Problem Statement

Design an elevator control system that can operate between four floors.

The system should:
- Accept a floor request from the user.
- Compare the requested floor with the current floor.
- Move the elevator upward or downward accordingly.
- Stop when the requested floor is reached.
- Perform door opening and closing operations.
- Return to the idle state after completing the operation.

## 3. Features

- Four-floor elevator control.
- FSM-based control mechanism.
- Automatic upward and downward movement.
- Floor selection using 2-bit input.
- Five different operating states.
- Clock counter for controlling transition speed.
- Asynchronous reset functionality.
- FPGA implementation and hardware testing.

## 4. Tools and Hardware Used

**Software:**
- Verilog HDL
- Xilinx Vivado Design Suite

**Hardware:**
- Boolean FPGA Development Board
- On-board 100 MHz clock

## 5. Inputs

| Input | Width | Description |
|---|---|---|
| clk | 1 bit | Clock signal |
| rst | 1 bit | Reset signal |
| request | 2 bits | Selects the requested floor |

**Floor Selection:**

| Floor | Binary Input |
|---|---|
| Ground Floor | 00 |
| Floor 1 | 01 |
| Floor 2 | 10 |
| Floor 3 | 11 |

## 6. Outputs

| Output | Width | Description |
|---|---|---|
| current_floor | 2 bits | Indicates the present floor |
| current_state | 3 bits | Indicates the current FSM state |

## 7. FSM States

The elevator controller consists of five states.

| State | Binary Encoding | Description |
|---|---|---|
| IDLE | 000 | Elevator waits for a request |
| MOVE_UP | 001 | Elevator moves upward |
| MOVE_DOWN | 010 | Elevator moves downward |
| DOOR_OPEN | 011 | Elevator door opens |
| DOOR_CLOSE | 100 | Elevator door closes |

## 8. FSM Transition Logic

The elevator operation is controlled using the following transition conditions:

1. **IDLE:** Compares the requested floor with the current floor.
2. **MOVE_UP:** Moves the elevator one floor upward until the requested floor is reached.
3. **MOVE_DOWN:** Moves the elevator one floor downward until the requested floor is reached.
4. **DOOR_OPEN:** Opens the elevator door after reaching the requested floor.
5. **DOOR_CLOSE:** Closes the door and returns the controller to IDLE.

A clock counter is used to control the speed of state transitions.

## 9. State Diagram

The following diagram represents the state transitions of the elevator controller.

![Elevator FSM State Diagram](Image/State%20Diagram.png)

## 10. Design Code

The complete Verilog design is available in:

`Source/elevator.v`

The design includes:
- State declaration.
- Sequential logic.
- Combinational next-state logic.
- Clock counter for controlled transitions.

## 11. Testbench Code

The testbench is available in:

`Source/elevator_tb.v`

The testbench verifies the elevator operation by applying different floor requests and checking the corresponding floor and state transitions.

## 12. Simulation

Behavioral simulation is performed using Xilinx Vivado.

The simulation verifies:
- Clock and reset operation.
- Floor request inputs.
- Upward and downward movement.
- Floor transitions.
- FSM state transitions.

The waveform configuration is available in:

`Simulation/elevator_tb_behav.wcfg`

## 13. FPGA Implementation

The design is implemented on the Boolean FPGA Development Board using Xilinx Vivado.

Implementation steps:
1. RTL design creation.
2. Behavioral simulation.
3. Synthesis.
4. Pin assignment using the XDC constraints file.
5. Implementation.
6. Bitstream generation.
7. FPGA programming and hardware verification.

The pin assignments are available in:

`Constraints/constraints.xdc`

## 14. Final Output

The elevator controller successfully demonstrates four-floor selection, controlled floor movement, and FSM-based door operations on FPGA hardware.

## 15. Author

**Neha J**

Electronics and Communication Engineering

**Project:** Verilog-Based Elevator FSM

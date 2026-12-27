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


`timescale 1ns / 1ps

module elevator(clk,rst,request,current_floor,current_state);

input clk,rst;
input [1:0] request;
output reg [1:0] current_floor;
output reg [2:0] current_state;

reg [2:0] next_state;
reg [26:0] clk_count;

parameter TICK = 100_000_000;

parameter idle=3'b000,
          move_up=3'b001,
          move_down=3'b010,
          door_open=3'b011,
          door_close=3'b100;

parameter ground=2'b00,
          floor_1=2'b01,
          floor_2=2'b10,
          floor_3=2'b11;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        clk_count <= 0;
        current_state <= idle;
        current_floor <= ground;
    end
    else if(clk_count == TICK-1)
    begin
        clk_count <= 0;
        current_state <= next_state;

        if(current_state == move_up && current_floor < request)
            current_floor <= current_floor + 1'b1;
        else if(current_state == move_down && current_floor > request)
            current_floor <= current_floor - 1'b1;
    end
    else
        clk_count <= clk_count + 1'b1;
end

always @(*)
begin
    next_state = current_state;

    if(current_state == idle)
    begin
        if(request == current_floor)
            next_state = door_open;
        else if(request < current_floor)
            next_state = move_down;
        else
            next_state = move_up;
    end
    else if(current_state == move_up)
    begin
        if(request == current_floor)
            next_state = door_open;
        else
            next_state = move_up;
    end
    else if(current_state == move_down)
    begin
        if(request == current_floor)
            next_state = door_open;
        else
            next_state = move_down;
    end
    else if(current_state == door_open)
        next_state = door_close;
    else if(current_state == door_close)
        next_state = idle;
    else
        next_state = idle;
end

endmodule


## 11. Testbench Code

The testbench is available in:
`timescale 1ns / 1ps
module elevator_tb;
reg clk,rst;
reg [1:0] request;
wire [1:0] current_floor;
wire [2:0] current_state;
wire [2:0] next_state;
elevator uut(clk,rst,request,current_floor,current_state);
initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end
initial
begin
    $monitor("Time=%0t , Request=%b ,Floor=%b ,Current_State=%b ",
              $time,request,current_floor,current_state);
    rst = 1;
    request = 2'b00;
    #10 rst = 0;
    request = 2'b11;
    #60 request = 2'b01;
    #60 request = 2'b10;
    #60 request = 2'b00;
    #50  $finish;
end

endmodule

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

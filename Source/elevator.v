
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

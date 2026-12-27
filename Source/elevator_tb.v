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

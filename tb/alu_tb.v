`timescale 1ns/1ns
module alu_tb;
    reg  [3:0] a, b;
    reg  [1:0] op;
    wire [3:0] y;
    wire       carry;

    alu dut (.a(a), .b(b), .op(op), .y(y), .carry(carry));

    initial begin
        $dumpfile("sim/alu.vcd");
        $dumpvars(0, alu_tb);
        $monitor("op=%b a=%d b=%d | y=%d carry=%b", op, a, b, y, carry);

        op = 2'b00; a = 7;  b = 5;  #10;
        op = 2'b00; a = 9;  b = 8;  #10;
        op = 2'b01; a = 9;  b = 4;  #10;
        op = 2'b01; a = 3;  b = 5;  #10;
        op = 2'b10; a = 12; b = 10; #10;
        op = 2'b11; a = 12; b = 10; #10;
        $finish;
    end
endmodule

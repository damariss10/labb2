`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/18/2026 12:46:42 PM
// Design Name: 
// Module Name: tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module mux_tb;

    // Testbench signals
    reg  [3:0] in;
    reg  [1:0] s;
    wire out;
                                         
    // Instantiate the DUT (Device Under Test)
    mux uut (
        .in(in),
        .s(s),
        .out(out)
    );

    initial begin
        $display("Time |  s  |   in   | out");
        $display("----------------------------");

        // Test case 1
        in = 4'b0001; s = 2'b00; #10;
        $display("%4t | %b | %b |  %b", $time, s, in, out);

        in = 4'b0001; s = 2'b01; #10;
        $display("%4t | %b | %b |  %b", $time, s, in, out);

        in = 4'b0001; s = 2'b10; #10;
        $display("%4t | %b | %b |  %b", $time, s, in, out);

        in = 4'b0001; s = 2'b11; #10;
        $display("%4t | %b | %b |  %b", $time, s, in, out);

        // Test case 2 (different input pattern)
        in = 4'b1010;

        s = 2'b00; #10;
        $display("%4t | %b | %b |  %b", $time, s, in, out);

        s = 2'b01; #10;
        $display("%4t | %b | %b |  %b", $time, s, in, out);

        s = 2'b10; #10;
        $display("%4t | %b | %b |  %b", $time, s, in, out);

        s = 2'b11; #10;
        $display("%4t | %b | %b |  %b", $time, s, in, out);

        // Finish simulation
        $finish;
    end

endmodule

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/11/2026 10:48:03 AM
// Design Name: 
// Module Name: mux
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

// make sw 0 and 1 be the swirch lines and makw 2-4 be the inputs
module mux(
    input [3:0] in, // 4 inputs
    input [1:0] s, // 2 lines
    output wire out // one output
    );
    
    wire w0,w1,w2,w3;
    wire s0not, s1not; // the inverteted s
   
    //not gates -> inverters
    not (s0not, s[0]);
    not (s1not, s[1]);
    
    // and gates-> 3 inputs 
    and (w0, in[0], s1not, s0not); // 00
    and (w1, in[1], s1not, s[0]); // 01
    and (w2, in[2], s[1], s0not); // 10
    and (w3, in[3], s[1], s[0]); // 11
    
    //or gates -> 4 inputs 
    or (out, w0, w1, w2, w3);
endmodule

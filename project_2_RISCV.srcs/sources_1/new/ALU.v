`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.09.2025 16:36:07
// Design Name: 
// Module Name: ALU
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

module ALU(A,B,Result,ALUControl,OverFlow,Carry,Zero,Negative);
    input [31:0]A,B;
    input [2:0]ALUControl;
    output Carry,OverFlow,Zero,Negative;
    output [31:0]Result;
    wire Cout;
    wire [31:0]Sum;

    // CRITICAL FIX: Make sure addition/subtraction logic is correct
    assign {Cout,Sum} = (ALUControl[0] == 1'b0) ? A + B :        // ADD when ALUControl[0] = 0
                                                  (A + ((~B)+1)); // SUB when ALUControl[0] = 1

    // CRITICAL FIX: Make sure Result assignment is correct
    assign Result = (ALUControl == 3'b000) ? Sum :     // ADD - ALUControl = 000
                    (ALUControl == 3'b001) ? Sum :     // SUB - ALUControl = 001  
                    (ALUControl == 3'b010) ? A & B :   // AND - ALUControl = 010
                    (ALUControl == 3'b011) ? A | B :   // OR  - ALUControl = 011
                    (ALUControl == 3'b101) ? {{31{1'b0}},(Sum[31])} : // SLT - ALUControl = 101
                                             {32{1'b0}};              // Default

    assign OverFlow = ((Sum[31] ^ A[31]) & 
                      (~(ALUControl[0] ^ B[31] ^ A[31])) &
                      (~ALUControl[1]));
    assign Carry = ((~ALUControl[1]) & Cout);
    assign Zero = &(~Result);
    assign Negative = Result[31];
endmodule
//module ALU(A,B,Result,ALUControl,OverFlow,Carry,Zero,Negative);

//    input [31:0]A,B;
//    input [2:0]ALUControl;
//    output Carry,OverFlow,Zero,Negative;
//    output [31:0]Result;

//    wire Cout;
//    wire [31:0]Sum;

//    assign {Cout,Sum} = (ALUControl[0] == 1'b0) ? A + B :
//                                          (A + ((~B)+1)) ;
//    assign Result = (ALUControl == 3'b000) ? Sum :
//                    (ALUControl == 3'b001) ? Sum :
//                    (ALUControl == 3'b010) ? A & B :
//                    (ALUControl == 3'b011) ? A | B :
//                    (ALUControl == 3'b101) ? {{31{1'b0}},(Sum[31])} : {32{1'b0}};
    
//    assign OverFlow = ((Sum[31] ^ A[31]) & 
//                      (~(ALUControl[0] ^ B[31] ^ A[31])) &
//                      (~ALUControl[1]));
//    assign Carry = ((~ALUControl[1]) & Cout);
//    assign Zero = &(~Result);
//    assign Negative = Result[31];

//endmodule

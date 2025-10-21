`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.09.2025 16:37:24
// Design Name: 
// Module Name: ALU_Decoder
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

module ALU_Decoder(ALUOp,funct3,funct7,op,ALUControl);
    input [1:0]ALUOp;
    input [2:0]funct3;
    input [6:0]funct7,op;
    output reg [2:0]ALUControl;

    // ULTRA-SIMPLE VERSION TO ELIMINATE BUGS
    always @(*) begin
        case(ALUOp)
            2'b00: ALUControl = 3'b000;  // ADD for I-type, Load, Store
            2'b01: ALUControl = 3'b001;  // SUB for Branch
            2'b10: begin  // R-type instructions
                case(funct3)
                    3'b000: begin  // ADD or SUB
                        if(funct7[5] == 1'b1)
                            ALUControl = 3'b001;  // SUB
                        else
                            ALUControl = 3'b000;  // ADD
                    end
                    3'b010: ALUControl = 3'b101;  // SLT
                    3'b110: ALUControl = 3'b011;  // OR
                    3'b111: ALUControl = 3'b010;  // AND
                    default: ALUControl = 3'b000; // Default ADD
                endcase
            end
            default: ALUControl = 3'b000;  // Default ADD
        endcase
    end
endmodule
//module ALU_Decoder(ALUOp,funct3,funct7,op,ALUControl);

//    input [1:0]ALUOp;
//    input [2:0]funct3;
//    input [6:0]funct7,op;
//    output [2:0]ALUControl;

//    // Method 1 
//    // assign ALUControl = (ALUOp == 2'b00) ? 3'b000 :
//    //                     (ALUOp == 2'b01) ? 3'b001 :
//    //                     (ALUOp == 2'b10) ? ((funct3 == 3'b000) ? ((({op[5],funct7[5]} == 2'b00) | ({op[5],funct7[5]} == 2'b01) | ({op[5],funct7[5]} == 2'b10)) ? 3'b000 : 3'b001) : 
//    //                                         (funct3 == 3'b010) ? 3'b101 : 
//    //                                         (funct3 == 3'b110) ? 3'b011 : 
//    //                                         (funct3 == 3'b111) ? 3'b010 : 3'b000) :
//    //                                        3'b000;

//    // Method 2
//    assign ALUControl = (ALUOp == 2'b00) ? 3'b000 :
//                        (ALUOp == 2'b01) ? 3'b001 :
//                        ((ALUOp == 2'b10) & (funct3 == 3'b000) & ({op[5],funct7[5]} == 2'b11)) ? 3'b001 : 
//                        ((ALUOp == 2'b10) & (funct3 == 3'b000) & ({op[5],funct7[5]} != 2'b11)) ? 3'b000 : 
//                        ((ALUOp == 2'b10) & (funct3 == 3'b010)) ? 3'b101 : 
//                        ((ALUOp == 2'b10) & (funct3 == 3'b110)) ? 3'b011 : 
//                        ((ALUOp == 2'b10) & (funct3 == 3'b111)) ? 3'b010 : 
//                                                                  3'b000 ;
//endmodule
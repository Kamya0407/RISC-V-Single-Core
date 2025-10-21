`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.09.2025 16:36:07
// Design Name: 
// Module Name: Register file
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

module Register_File(clk,rst,WE3,WD3,A1,A2,A3,RD1,RD2);
    input clk,rst,WE3;
    input [4:0]A1,A2,A3;
    input [31:0]WD3;
    output [31:0]RD1,RD2;

    reg [31:0] Register [31:0];
    integer i;

    // Initialize all registers to zero
    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            Register[i] = 32'h00000000;
        end
        // You can still initialize specific test values if needed
        //Register[5] = 32'h00000005;
        //Register[6] = 32'h00000004;
    end

    // Write operation (only on clock edge, ignore writes to x0)
    always @ (posedge clk) begin
        if(WE3 && (A3 != 5'b00000)) begin  // Prevent writes to x0
            Register[A3] <= WD3;
        end
    end

    // Read operations (combinational, x0 always returns 0)
    assign RD1 = (~rst) ? 32'd0 : ((A1 == 5'b00000) ? 32'd0 : Register[A1]);
    assign RD2 = (~rst) ? 32'd0 : ((A2 == 5'b00000) ? 32'd0 : Register[A2]);

endmodule

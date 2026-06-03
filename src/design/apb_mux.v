`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/02/2026 03:22:53 PM
// Design Name: 
// Module Name: apb_mux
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

`timescale 1ns / 1ps
module apb_mux (
    input  wire        PSEL1,
    input  wire        PSEL2,
    input  wire        PENABLE,
    input  wire        PWRITE,
    input  wire [7:0]  PADDR,
    input  wire [7:0]  PWDATA,
    output wire        SLV_PSEL1,
    input  wire [7:0]  SLV_PRDATA1,
    input  wire        SLV_PREADY1,
    output wire        SLV_PSEL2,
    input  wire [7:0]  SLV_PRDATA2,
    input  wire        SLV_PREADY2,
    output wire [7:0]  MST_PRDATA,
    output wire        MST_PREADY
);
    assign SLV_PSEL1 = PSEL1;
    assign SLV_PSEL2 = PSEL2;
    assign MST_PRDATA = PSEL1 ? SLV_PRDATA1 :PSEL2 ? SLV_PRDATA2 : 8'h00;
    assign MST_PREADY = PSEL1 ? SLV_PREADY1 :PSEL2 ? SLV_PREADY2 : 1'b1;
endmodule


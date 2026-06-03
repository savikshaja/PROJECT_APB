`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/02/2026 03:23:58 PM
// Design Name: 
// Module Name: apb_top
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
module apb_top (
    input  wire        PCLK,
    input  wire        PRESETn,
    input  wire        transfer,
    input  wire        READ_WRITE,
    input  wire [8:0]  apb_write_paddr,
    input  wire [7:0]  apb_write_data,
    input  wire [8:0]  apb_read_paddr,
    output wire [7:0]  apb_read_data_out
);
    wire [7:0]  PADDR;
    wire [7:0]  PWDATA;
    wire        PWRITE;
    wire        PENABLE;
    wire        PSEL1;
    wire        PSEL2;
    wire [7:0]  PRDATA;
    wire        PREADY;
    wire        slv_psel1,  slv_psel2;
    wire [7:0]  slv_prdata1, slv_prdata2;
    wire        slv_pready1, slv_pready2;
    apb_master u_master (
        .PCLK              (PCLK),
        .PRESETn           (PRESETn),
        .transfer          (transfer),
        .READ_WRITE        (READ_WRITE),
        .apb_write_paddr   (apb_write_paddr),
        .apb_write_data    (apb_write_data),
        .apb_read_paddr    (apb_read_paddr),
        .apb_read_data_out (apb_read_data_out),
        .PADDR             (PADDR),
        .PWRITE            (PWRITE),
        .PENABLE           (PENABLE),
        .PSEL1             (PSEL1),
        .PSEL2             (PSEL2),
        .PWDATA            (PWDATA),
        .PREADY            (PREADY),
        .PRDATA            (PRDATA)
    );
    apb_mux u_mux (
        .PSEL1       (PSEL1),
        .PSEL2       (PSEL2),
        .PENABLE     (PENABLE),
        .PWRITE      (PWRITE),
        .PADDR       (PADDR),
        .PWDATA      (PWDATA),
        .SLV_PSEL1   (slv_psel1),
        .SLV_PRDATA1 (slv_prdata1),
        .SLV_PREADY1 (slv_pready1),
        .SLV_PSEL2   (slv_psel2),
        .SLV_PRDATA2 (slv_prdata2),
        .SLV_PREADY2 (slv_pready2),
        .MST_PRDATA  (PRDATA),
        .MST_PREADY  (PREADY)
    );
    apb_slave u_slave1 (
        .PCLK    (PCLK),
        .PRESETn (PRESETn),
        .PSEL    (slv_psel1),
        .PENABLE (PENABLE),
        .PWRITE  (PWRITE),
        .PADDR   (PADDR),
        .PWDATA  (PWDATA),
        .PRDATA  (slv_prdata1),
        .PREADY  (slv_pready1),
        .PSLVERR ()
    );
    apb_slave u_slave2 (
        .PCLK    (PCLK),
        .PRESETn (PRESETn),
        .PSEL    (slv_psel2),
        .PENABLE (PENABLE),
        .PWRITE  (PWRITE),
        .PADDR   (PADDR),
        .PWDATA  (PWDATA),
        .PRDATA  (slv_prdata2),
        .PREADY  (slv_pready2),
        .PSLVERR ()
    );
endmodule

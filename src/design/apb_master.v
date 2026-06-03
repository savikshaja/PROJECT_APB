`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/02/2026 03:20:47 PM
// Design Name: 
// Module Name: apb_master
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
module apb_master (
    input  wire        PCLK,
    input  wire        PRESETn,
    input  wire        transfer,
    input  wire        READ_WRITE,
    input  wire [8:0]  apb_write_paddr,
    input  wire [7:0]  apb_write_data,
    input  wire [8:0]  apb_read_paddr,
    output reg  [7:0]  apb_read_data_out,
    output reg  [7:0]  PADDR,
    output reg         PWRITE,
    output reg         PENABLE,
    output reg         PSEL1,
    output reg         PSEL2,
    output reg  [7:0]  PWDATA,
    input  wire        PREADY,
    input  wire [7:0]  PRDATA
);
    localparam IDLE   = 2'b00;
    localparam SETUP  = 2'b01;
    localparam ACCESS = 2'b10;
    reg [1:0] state, next_state;
    always @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) state <= IDLE;
        else          state <= next_state;
    end
    
    always @(*) begin
        case (state)
            IDLE:   next_state = transfer ? SETUP : IDLE;
            SETUP:  next_state = ACCESS;
            ACCESS:
                if      (PREADY &&  transfer) next_state = SETUP;
                else if (PREADY && !transfer) next_state = IDLE;
                else                          next_state = ACCESS;
            default: next_state = IDLE;
        endcase
    end
    always @(*) begin
            PADDR             = 8'h00;
            PWDATA            = 8'h00;
            PWRITE            = 1'b0;
            PSEL1             = 1'b0;
            PSEL2             = 1'b0;
            PENABLE           = 1'b0;
           // apb_read_data_out = 8'h00;   
            case (state)
                IDLE: begin
                    PENABLE = 1'b0;
                    PSEL1   = 1'b0;
                    PSEL2   = 1'b0;
                end
                SETUP: begin
                    PENABLE = 1'b0;
                    PWRITE  = READ_WRITE;
                    if (READ_WRITE) begin
                        PADDR  = apb_write_paddr[7:0];
                        PWDATA = apb_write_data;
                        PSEL1  = ~apb_write_paddr[8];
                        PSEL2  =  apb_write_paddr[8];
                    end else begin
                        PADDR  = apb_read_paddr[7:0];
                        PSEL1  = ~apb_read_paddr[8];
                        PSEL2  =  apb_read_paddr[8];
                    end
                end

                ACCESS: begin
                    PENABLE = 1'b1;
                    PWRITE  = READ_WRITE;
                    if (READ_WRITE) begin
                        PADDR  = apb_write_paddr[7:0];
                        PWDATA = apb_write_data;
                        PSEL1  = ~apb_write_paddr[8];
                        PSEL2  =  apb_write_paddr[8];
                    end else begin
                        PADDR  = apb_read_paddr[7:0];
                        PSEL1  = ~apb_read_paddr[8];
                        PSEL2  =  apb_read_paddr[8];
                    end                   
                end
            endcase
        end
 always@(posedge PCLK or negedge PRESETn)
 begin
    if(!PRESETn)
        apb_read_data_out<=8'd0;
    else begin
        if(state==ACCESS && PREADY && !READ_WRITE)
            apb_read_data_out<=PRDATA;
    end
end
endmodule


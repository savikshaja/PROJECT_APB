`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/02/2026 03:21:51 PM
// Design Name: 
// Module Name: apb_slave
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
module apb_slave(
    input           PCLK,
    input           PRESETn,
     input           PSEL,
    input           PENABLE,
    input           PWRITE,
    input  [7:0]    PADDR,
    input  [7:0]    PWDATA,
    output [7:0]    PRDATA,
    output          PREADY,
    output          PSLVERR
 );
 reg [7:0] mem [0:255];
 integer i;
 always @(posedge PCLK or negedge PRESETn)
begin
    if(!PRESETn)
    begin
        for(i=0;i<256;i=i+1)
            mem[i] <= 8'h00;
    end
    else
    begin
        if(PSEL && PENABLE && PWRITE && PREADY)
        begin
            mem[PADDR] <= PWDATA;
        end
    end
end
assign PRDATA  = (PSEL && PENABLE && !PWRITE)? mem[PADDR]: 8'd0;
assign PREADY  = PSEL && PENABLE;
assign PSLVERR = 1'b0;
endmodule


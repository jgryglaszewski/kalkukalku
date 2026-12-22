`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/22/2026 11:52:42 AM
// Design Name: 
// Module Name: top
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


module top(
    input clk,
    input rst,
    input [3:0] row,
    output [3:0] col,
    output [3:0] prssd_key
    );
    logic en;
//    logic lng_en;
    clk_div en_gen(.clk,.rst,.en);
//    lng_sig_gen lng_en_gen(.clk,.rst,.en,.lng_en);
    keys keys_checker(.clk,.rst,.en/*,.lng_en*/,.row,.col,.prssd_key);
endmodule

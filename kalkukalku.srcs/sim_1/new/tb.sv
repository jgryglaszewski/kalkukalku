`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/22/2026 12:05:20 PM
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


module tb();
    logic clk, rst;
    logic en;
    logic lng_en;
    logic [3:0] row,col,prssd_key;
    
    clk_div #(.div(20)) en_gen(.clk,.rst,.en);
    lng_sig_gen lng_en_gen(.clk,.rst,.en,.lng_en);
    keys keys_checker(.clk,.rst,.en,.lng_en,.row,.col,.prssd_key);
    
    initial begin
        clk = 1'b0;
        rst = 1'b1;
        row=4'h7;
        #10 rst = 1'b0;
        #102 row=4'b1011;
        #102 row=4'b1110;
        #200 $finish;
    end
    
    always
        #1 clk = ~clk;
    
endmodule

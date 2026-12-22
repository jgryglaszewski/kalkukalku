`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/22/2026 10:51:43 AM
// Design Name: 
// Module Name: clk_div_keys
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


module clk_div #(parameter div=10_000_000) (
    input clk,
    input rst,
    output en
    );
    logic [$clog2(div)-1:0] cnt;
    always_ff @(posedge clk) begin
        if(rst) cnt<='0;
        else if(en) cnt<='0;
        else cnt <= cnt+1'b1;
    end
    assign en = cnt==div-1;
endmodule

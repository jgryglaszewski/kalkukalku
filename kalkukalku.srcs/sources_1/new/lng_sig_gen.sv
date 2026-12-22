`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/22/2026 11:01:23 AM
// Design Name: 
// Module Name: lng_sig_gen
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


module lng_sig_gen #(parameter p=4)(
    input clk,
    input rst,
    input en,
    output lng_en
    );
    logic [$clog2(p):0] cnt;
    always_ff @(posedge clk) begin
        if(rst) cnt<='0;
        else if(en) cnt<=1'b1;
        if(lng_en) cnt<=cnt+1'b1;
    end
    assign lng_en=cnt<=p && cnt>1'b0;
endmodule

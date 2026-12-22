`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/22/2026 11:12:08 AM
// Design Name: 
// Module Name: keys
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


module keys(
    input clk,
    input rst,
    input en,
    input [3:0] row,
    output logic [3:0] col,
    output logic [3:0] prssd_key //pressed
    );
    always_ff @(posedge clk) begin
        if(rst) begin
            col<=4'b1110;
            prssd_key<=4'hc; //TODO ustawic na 'c' czyszczouce
        end
        else if(en) begin 
            col<={col[2:0],col[3]};
            
            case (col)
                4'b1110: begin
                    case (row)
                        4'b1110: prssd_key <= 4'h1; //1
                        4'b1101: prssd_key <= 4'h4; //4
                        4'b1011: prssd_key <= 4'h7; //7
                        4'b0111: prssd_key <= 4'h0; //0
                    endcase
                end
                4'b1101: begin                          
                    case (row)                          
                        4'b1110: prssd_key <= 4'h2; //2 
                        4'b1101: prssd_key <= 4'h5; //5 
                        4'b1011: prssd_key <= 4'h8; //8 
                        4'b0111: prssd_key <= 4'hf; //f 
                    endcase                             
                end
                4'b1011: begin                            
                    case (row)                             
                        4'b1110: prssd_key <= 4'h3; //3    
                        4'b1101: prssd_key <= 4'h6; //6    
                        4'b1011: prssd_key <= 4'h9; //9    
                        4'b0111: prssd_key <= 4'he; //e                                   
                    endcase                             
                end
                4'b0111: begin                          
                    case (row)                          
                        4'b1110: prssd_key <= 4'ha; //a 
                        4'b1101: prssd_key <= 4'hb; //b
                        4'b1011: prssd_key <= 4'hc; //c 
                        4'b0111: prssd_key <= 4'hd; //d 
                    endcase                             
                end
            endcase
            
        end
    end
endmodule

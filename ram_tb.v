`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.03.2026 21:47:48
// Design Name: 
// Module Name: ram_tb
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


module ram_tb(

    );
    reg clk,rst,wr_enb;
    reg [3:0] wr_addr;
    reg [7:0] data_in;
    reg [3:0] rd_addr;
    reg rd_enb;
    wire [7:0] data_out;
    
    RAM8_8 dut(clk,rst,wr_enb,wr_addr,data_in,rd_addr,data_out);
    
    initial
    begin
    {clk,rst,wr_enb,wr_addr,data_in,rd_addr,rd_enb}=0;
    end
    
    always #5 clk=~clk;
    
    initial
    begin
    rst=1;
    #10;
    rst=0;
    wr_enb=1;
    wr_addr=3'b100;
    data_in=5;
    #10;
    wr_enb=1;
    wr_addr=3'b101;
    data_in=10;
    #10;
    
    rd_enb=1;
    rd_addr=3'b100;
    #10;
    rd_addr=3'b101;
    
    
    $finish;
    
    end
    
  
   
endmodule

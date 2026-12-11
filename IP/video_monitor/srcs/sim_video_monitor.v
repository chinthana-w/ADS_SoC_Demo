`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/23/2019 10:11:09 AM
// Design Name: 
// Module Name: sim
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: Stimulus module named sim, not a synthesizable monitor.
//              Clock period is 10 time units. reset starts at 1 and
//              drops after 100 clocks. start is pulsed for one clock
//              after 300 further clocks. Y is held at 10'h148 and
//              CbCr at 10'h098. The instance is video_monitor, whose
//              source srcs/video_monitor.sv is not in this repository,
//              so this file cannot be compiled from the tree as it is.
// 
// Dependencies: video_monitor (missing; see above)
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//              Create Date in the original template header: 06/23/2019.
//              No engineer name is filled in.

//////////////////////////////////////////////////////////////////////////////////


module sim(

    );
    reg clk;
    reg reset;
    reg start;
    reg [9:0]   Y;
    reg [9:0]   CbCr;
    
    video_monitor video_monitor_inst(  
        .clk    (clk),
        .reset  (reset),
        .start  (start),
        .Y_in   (Y),
        .CbCr_in(CbCr)                   
    );
    
    always begin
        #5 clk = !clk;
    end
    
    initial begin
        clk     <= 1'b0;
        reset   <= 1'b1;
        start   <= 1'b0;
        Y       <= 10'h148;
        CbCr    <= 10'h098;
        repeat(100)@(posedge clk);
        reset   <= 1'b0;
        repeat(300)@(posedge clk);
        start   <= 1'b1;
        @(posedge clk);
        start   <= 1'b0;        
    end
endmodule

//Verification of mxu
`timescale 1ns/1ps


module MXU_tb;

    logic clk = 0;
    logic rst; 
    logic en;

    logic signed [7:0] a_in0, a_in1;
    logic signed [7:0] b_in0, b_in1;
    logic signed [31:0] acc0, acc1, acc2, acc3;

    int errors = 0;

    MXU dut(.clk(clk), .rst(rst), .en(en), .a_in0(a_in0), .a_in1(a_in1), .b_in0(b_in0), .b_in1(b_in1), .acc0(acc0), .acc1(acc1), .acc2(acc2), .acc3(acc3));

    always #5 clk = ~clk;

    task automatic scoreboard(
        input logic signed [31:0] exp0,
        input logic signed [31:0] exp1,
        input logic signed [31:0] exp2,
        input logic signed [31:0] exp3
    );

        if(acc0 !== exp0 || acc1 !== exp1 || acc2 !== exp2 || acc3 !== exp3) begin

            $display("FAIL at time %0t", $time);

            $display("Expected: %0d %0d %0d %0d", exp0, exp1, exp2, exp3);
            $display("Got: %0d %0d %0d %0d", acc0, acc1, acc2, acc3);

            errors++;

        end

        else begin
            $display("PASS at time %0d", $time);
        end

    endtask


    initial begin
        rst = 1;
        en = 0;

        a_in0 = 0;
        a_in1 = 0;
        b_in0 = 0;
        b_in1 = 0;

        @(negedge clk)
        rst = 0;
        en = 1;

        a_in0 = 1;
        a_in1 = 0;
        b_in0 = 5;
        b_in1 = 10;
            
        @(posedge clk)
        #1;

        scoreboard(5, 0, 0, 0);

        @(negedge clk)
        rst = 0;
        en = 1;

        a_in0 = 43;
        a_in1 = 1;
        b_in0 = 2;
        b_in1 = -4;

        @(posedge clk)
        #1;

        scoreboard(91, -4, 5, 0);

        @(negedge clk)
        rst = 0;
        en = 1;

        a_in0 = 10;
        a_in1 = -24;
        b_in0 = -50;
        b_in1 = 19;

        @(posedge clk)
        #1;

        scoreboard(-409, 813, -43, -4);

            
        if(errors == 0)
            $display("ALL TESTS PASSED");
        else
            $fatal(1, "FAILED: %0d test fails", errors);

        $finish;
    end


endmodule
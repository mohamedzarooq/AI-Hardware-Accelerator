module MXU(
    input logic clk,
    input logic rst,
    input logic en,
    input logic signed [7:0] a_in0, a_in1,
    input logic signed [7:0] b_in0, b_in1,
    output logic signed [31:0] acc0, acc1, acc2, acc3
);

    logic signed [7:0] a0, a1;
    logic signed [7:0] b0, b1;


    MAC m1(.a(a_in0), .b(b_in0), .en(en), .clk(clk), .rst(rst), .acc(acc0), .a_out(a0), .b_out(b0)); //top left

    MAC m2(.a(a_in1), .b(b0), .en(en), .clk(clk), .rst(rst), .acc(acc2), .a_out(a1), .b_out()); //bottom left

    MAC m3(.a(a0), .b(b_in1), .en(en), .clk(clk), .rst(rst), .acc(acc1), .a_out(), .b_out(b1)); //top right

    MAC m4(.a(a1), .b(b1), .en(en), .clk(clk), .rst(rst), .acc(acc3), .a_out(), .b_out()); //bottom right

   


endmodule
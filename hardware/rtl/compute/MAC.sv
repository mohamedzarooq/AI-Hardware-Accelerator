//multiply accumulate core: does this Y = XW + B, with X being input activation, 
//W being the weight, and B being the current value of Y


module MAC(
    input logic signed [7:0] a,
    input logic signed [7:0] b,
    input logic en,
    input logic clk,
    input logic rst,
    output logic signed [31:0] acc,
    output logic signed [7:0] a_out, 
    output logic signed [7:0] b_out

);

    always_ff @(posedge clk or posedge rst) begin
        if(rst) begin
            acc <= '0;
            a_out <= '0;
            b_out <= '0;
        end
        else if(en) begin
            acc <= acc + (a * b);
            a_out <= a;
            b_out <= b;
        end
    end


endmodule
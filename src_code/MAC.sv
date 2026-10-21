//multiply accumulate core: does this Y = XW + B, with X being input activation, 
//W being the weight, and B being the current value of Y


module MAC(
    input logic signed [7:0] x,
    input logic signed [7:0] w,
    input logic en,
    input logic clk,
    input logic rst,
    output logic signed [31:0] acc

);

    always_ff @(posedge clk or posedge rst) begin
        if(rst) begin
            acc <= '0;
        end
        else if(en) begin
            acc <= acc + (x * w);
        end
    end


endmodule
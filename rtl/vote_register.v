module vote_register (
    input clk,
    input rst,
    input [3:0] vote_set,
    output reg [3:0] V,
    output new_vote
);

assign new_vote = |(vote_set & ~V);

always @(posedge clk or posedge rst) begin
    if (rst)
        V <= 4'b0000;
    else
        V <= V | vote_set;
end

endmodule

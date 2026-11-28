module vote_counter (
    input clk,
    input rst,
    input vote_enable,
    output reg [2:0] COUNT,
    output MAX_VOTE
);

assign MAX_VOTE = (COUNT == 3'd4);

always @(posedge clk or posedge rst) begin
    if (rst)
        COUNT <= 3'd0;
    else if (vote_enable && !MAX_VOTE)
        COUNT <= COUNT + 1'b1;
end

endmodule

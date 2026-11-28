module mini_voting_machine (
    input clk,
    input rst,
    input [3:0] D,
    input [1:0] SEL,
    input EN_GLOBAL,

    output [3:0] V,
    output [2:0] COUNT,
    output MAX_VOTE
);

wire mux_out;
wire [3:0] decoder_out;
wire [3:0] vote_set;
wire new_vote;

mux4to1 M1 (
    .D(D),
    .SEL(SEL),
    .Y(mux_out)
);

decoder2to4 M2 (
    .SEL(SEL),
    .EN(EN_GLOBAL & mux_out),
    .Y(decoder_out)
);

assign vote_set = decoder_out;

vote_register M3 (
    .clk(clk),
    .rst(rst),
    .vote_set(vote_set),
    .V(V),
    .new_vote(new_vote)
);

vote_counter M4 (
    .clk(clk),
    .rst(rst),
    .vote_enable(new_vote),
    .COUNT(COUNT),
    .MAX_VOTE(MAX_VOTE)
);

endmodule

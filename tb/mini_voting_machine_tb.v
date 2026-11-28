module mini_voting_machine_tb;

reg clk;
reg rst;
reg [3:0] D;
reg [1:0] SEL;
reg EN_GLOBAL;

wire [3:0] V;
wire [2:0] COUNT;
wire MAX_VOTE;

mini_voting_machine DUT (
    .clk(clk),
    .rst(rst),
    .D(D),
    .SEL(SEL),
    .EN_GLOBAL(EN_GLOBAL),
    .V(V),
    .COUNT(COUNT),
    .MAX_VOTE(MAX_VOTE)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("sim/voting.vcd");
    $dumpvars(0, mini_voting_machine_tb);
    clk = 0;
    rst = 1;
    D = 0;
    SEL = 0;
    EN_GLOBAL = 0;

    #10;
    rst = 0;

    // Candidate 0 votes
    D = 4'b0001;
    SEL = 2'b00;
    EN_GLOBAL = 1;
    #10;

    // Candidate 1 votes
    D = 4'b0010;
    SEL = 2'b01;
    #10;

    // Candidate 2 votes
    D = 4'b0100;
    SEL = 2'b10;
    #10;

    // Candidate 3 votes
    D = 4'b1000;
    SEL = 2'b11;
    #10;

    // Candidate 0 tries to vote again
    D = 4'b0001;
    SEL = 2'b00;
    #10;

    EN_GLOBAL = 0;
    #10;

    $display("V = %b", V);
    $display("COUNT = %d", COUNT);
    $display("MAX_VOTE = %b", MAX_VOTE);

    if (COUNT == 4 && MAX_VOTE == 1)
        $display("TEST PASSED");
    else
        $display("TEST FAILED");

    $finish;
end

endmodule

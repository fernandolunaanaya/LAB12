module top(
    input sw,
    input btnC,
    input btnU,
    output [9:0] led
);

    wire z_oh, z_bn;
    wire [4:0] oh_state;
    wire [2:0] bn_state;

    one_hot_lab u_oh (.w(sw), .clk(btnC), .reset(btnU), .z(z_oh), .states(oh_state));
    binary_lab  u_bn (.w(sw), .clk(btnC), .reset(btnU), .z(z_bn), .state_out(bn_state));

    assign led[0]   = z_oh;
    assign led[1]   = z_bn;
    assign led[6:2] = oh_state;
    assign led[9:7] = bn_state;

endmodule
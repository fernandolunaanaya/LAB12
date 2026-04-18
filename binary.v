module binary_lab(
    input w, clk, reset,
    output z,
    output [2:0] state_out
);
    wire [2:0] s;
    reg [2:0] n;

    dff bit0(.Default(1'b0), .D(n[0]), .clk(clk), .reset(reset), .Q(s[0]));
    dff bit1(.Default(1'b0), .D(n[1]), .clk(clk), .reset(reset), .Q(s[1]));
    dff bit2(.Default(1'b0), .D(n[2]), .clk(clk), .reset(reset), .Q(s[2]));

    always @(*) begin
        case(s)
            3'b000: n = w ? 3'b011 : 3'b001; // A -> D or B
            3'b001: n = w ? 3'b011 : 3'b010; // B -> D or C
            3'b010: n = w ? 3'b011 : 3'b010; // C -> D or C
            3'b011: n = w ? 3'b100 : 3'b001; // D -> E or B
            3'b100: n = w ? 3'b100 : 3'b001; // E -> E or B
            default: n = 3'b000;
        endcase
    end

    assign z = (s == 3'b010) || (s == 3'b100);
    assign state_out = s;
endmodule
module one_hot_lab(
    input w, clk, reset,
    output z,
    output [4:0] states
);
    wire [4:0] n;
    wire [4:0] s;

    dff Adff(.Default(1'b1), .D(n[0]), .clk(clk), .reset(reset), .Q(s[0]));
    dff Bdff(.Default(1'b0), .D(n[1]), .clk(clk), .reset(reset), .Q(s[1]));
    dff Cdff(.Default(1'b0), .D(n[2]), .clk(clk), .reset(reset), .Q(s[2]));
    dff Ddff(.Default(1'b0), .D(n[3]), .clk(clk), .reset(reset), .Q(s[3]));
    dff Edff(.Default(1'b0), .D(n[4]), .clk(clk), .reset(reset), .Q(s[4]));

    assign n[0] = 1'b0; 
    assign n[1] = (~w & s[0]) | (~w & s[3]) | (~w & s[4]); 
    assign n[2] = (~w & s[1]) | (~w & s[2]);              
    assign n[3] = (w & s[0]) | (w & s[1]) | (w & s[2]);   
    assign n[4] = (w & s[3]) | (w & s[4]);                

    assign z = s[2] | s[4];
    assign states = s;
endmodule
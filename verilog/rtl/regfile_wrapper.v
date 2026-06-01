`default_nettype none

module regfile_wrapper (
`ifdef USE_POWER_PINS
    inout vccd1,
    inout vssd1,
`endif

    input  wire        clk,
    input  wire [76:0] macro_in,
    output wire [63:0] macro_out
);

    wire        we3;
    wire [3:0]  ra1;
    wire [3:0]  ra2;
    wire [3:0]  wa3;
    wire [31:0] wd3;
    wire [31:0] r15;
    wire [31:0] rd1;
    wire [31:0] rd2;

    assign we3 = macro_in[0];
    assign ra1 = macro_in[4:1];
    assign ra2 = macro_in[8:5];
    assign wa3 = macro_in[12:9];
    assign wd3 = macro_in[44:13];
    assign r15 = macro_in[76:45];

    assign macro_out = {rd2, rd1};

    regfile regfile_inst (
        .clk(clk),
        .we3(we3),
        .ra1(ra1),
        .ra2(ra2),
        .wa3(wa3),
        .wd3(wd3),
        .r15(r15),
        .rd1(rd1),
        .rd2(rd2)
    );

endmodule

`default_nettype wire

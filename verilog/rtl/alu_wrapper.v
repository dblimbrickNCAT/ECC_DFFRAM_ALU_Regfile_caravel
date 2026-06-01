`default_nettype none

module alu_wrapper (
`ifdef USE_POWER_PINS
    inout vccd1,
    inout vssd1,
`endif

    input  wire [65:0] macro_in,
    output wire [35:0] macro_out
);

    wire [31:0] a;
    wire [31:0] b;
    wire [1:0]  ALUControl;
    wire [31:0] Result;
    wire [3:0]  ALUFlags;

    assign a          = macro_in[31:0];
    assign b          = macro_in[63:32];
    assign ALUControl = macro_in[65:64];

    assign macro_out = {ALUFlags, Result};

    alu alu_inst (
        .a(a),
        .b(b),
        .ALUControl(ALUControl),
        .Result(Result),
        .ALUFlags(ALUFlags)
    );

endmodule

`default_nettype wire

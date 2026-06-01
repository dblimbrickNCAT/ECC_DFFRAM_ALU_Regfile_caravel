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

endmodule

`default_nettype wire

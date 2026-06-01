`default_nettype none

module alu_wrapper (
`ifdef USE_POWER_PINS
    inout vccd1,
    inout vssd1,
`endif
    input  wire [65:0] macro_in,
    output wire [35:0] macro_out
);

endmodule

`default_nettype wire

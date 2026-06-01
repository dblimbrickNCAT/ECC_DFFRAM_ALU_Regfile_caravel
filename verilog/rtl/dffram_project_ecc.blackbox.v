`default_nettype none

module dffram_project_ecc (
`ifdef USE_POWER_PINS
    inout vccd1,
    inout vssd1,
`endif

    input  wire        clk,

    input  wire [63:0] la_data_in,
    output wire [35:0] la_data_out,

    output wire        ram_en,
    output wire [3:0]  ram_we,
    output wire [8:0]  ram_addr,
    output wire [31:0] ram_din,
    input  wire [31:0] ram_dout
);

endmodule

`default_nettype wire

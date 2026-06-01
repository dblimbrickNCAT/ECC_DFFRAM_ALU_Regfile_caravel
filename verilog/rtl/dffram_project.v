module dffram_project (
`ifdef USE_POWER_PINS
    inout vccd1,
    inout vssd1,
`endif
//    input wb_clk_i,

    input  [63:0] la_data_in,
    output [31:0] la_data_out,

    output        ram_en,
    output [3:0]  ram_we,
    output [8:0]  ram_addr,
    output [31:0] ram_din,
    input  [31:0] ram_dout
);

    assign ram_addr = la_data_in[8:0];
    assign ram_din  = la_data_in[63:32];
    assign ram_we   = la_data_in[12:9];
    assign ram_en   = la_data_in[13];
    
    assign la_data_out = ram_dout; 

endmodule

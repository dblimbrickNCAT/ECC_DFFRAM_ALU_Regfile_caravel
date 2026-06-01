`default_nettype none

module top_controller (
    input wire wb_clk_i,

    input  wire [127:0] la_data_in,
    output wire [127:0] la_data_out,

    output wire [63:0] dffram_in,
    output wire [65:0] alu_in,
    output wire [76:0] regfile_in,
    output wire [63:0] ecc_in,

    input  wire [31:0] dffram_out,
    input  wire [35:0] alu_out,
    input  wire [63:0] regfile_out,
    input  wire [35:0] ecc_out

//    output wire        wbs_ack_o,
//    output wire [31:0] wbs_dat_o,
//    output wire [37:0] io_out,
//    output wire [37:0] io_oeb,
//    output wire [2:0]  user_irq
);

wire [1:0] design_sel;
wire [76:0] shared_in;

reg [127:0] la_data_reg;

always @(posedge wb_clk_i)
    la_data_reg <= la_data_in;

assign design_sel = la_data_reg[1:0];
assign shared_in  = la_data_reg[78:2];

// 00 = regular DFFRAM
// 01 = ALU
// 10 = register file
// 11 = ECC DFFRAM

wire dffram_sel  = (design_sel == 2'b00);
wire alu_sel     = (design_sel == 2'b01);
wire regfile_sel = (design_sel == 2'b10);
wire ecc_sel     = (design_sel == 2'b11);

assign dffram_in  = dffram_sel  ? shared_in[63:0] : 64'b0;
assign alu_in     = alu_sel     ? shared_in[65:0] : 66'b0;
assign regfile_in = regfile_sel ? shared_in       : 77'b0;
assign ecc_in     = ecc_sel     ? shared_in[63:0] : 64'b0;

// Padded outputs
wire [63:0] dffram_out_padded;
wire [63:0] alu_out_padded;
wire [63:0] ecc_out_padded;
wire [63:0] selected_out;

assign dffram_out_padded = {32'b0, dffram_out};
assign alu_out_padded    = {28'b0, alu_out};
assign ecc_out_padded    = {28'b0, ecc_out};

assign selected_out =
    dffram_sel  ? dffram_out_padded :
    alu_sel     ? alu_out_padded    :
    regfile_sel ? regfile_out       :
                  ecc_out_padded;

// LA output map
assign la_data_out[63:0]    = selected_out;
assign la_data_out[65:64]   = design_sel;
assign la_data_out[127:66]  = 62'b0;

// Unused Caravel interfaces
//assign wbs_ack_o = 1'b0;
//assign wbs_dat_o = 32'b0;
//assign io_out    = 38'b0;
//assign io_oeb    = {38{1'b1}};
//assign user_irq  = 3'b000;

endmodule

`default_nettype wire

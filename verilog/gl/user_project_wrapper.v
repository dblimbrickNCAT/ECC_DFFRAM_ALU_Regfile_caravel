module user_project_wrapper (user_clock2,
    wb_clk_i,
    wb_rst_i,
    wbs_ack_o,
    wbs_cyc_i,
    wbs_stb_i,
    wbs_we_i,
    vssa2,
    vdda2,
    vssa1,
    vdda1,
    vssd2,
    vccd2,
    vssd1,
    vccd1,
    analog_io,
    io_in,
    io_oeb,
    io_out,
    la_data_in,
    la_data_out,
    la_oenb,
    user_irq,
    wbs_adr_i,
    wbs_dat_i,
    wbs_dat_o,
    wbs_sel_i);
 input user_clock2;
 input wb_clk_i;
 input wb_rst_i;
 output wbs_ack_o;
 input wbs_cyc_i;
 input wbs_stb_i;
 input wbs_we_i;
 inout vssa2;
 inout vdda2;
 inout vssa1;
 inout vdda1;
 inout vssd2;
 inout vccd2;
 inout vssd1;
 inout vccd1;
 inout [28:0] analog_io;
 input [37:0] io_in;
 output [37:0] io_oeb;
 output [37:0] io_out;
 input [127:0] la_data_in;
 output [127:0] la_data_out;
 input [127:0] la_oenb;
 output [2:0] user_irq;
 input [31:0] wbs_adr_i;
 input [31:0] wbs_dat_i;
 output [31:0] wbs_dat_o;
 input [3:0] wbs_sel_i;

 wire \alu_in[0] ;
 wire \alu_in[10] ;
 wire \alu_in[11] ;
 wire \alu_in[12] ;
 wire \alu_in[13] ;
 wire \alu_in[14] ;
 wire \alu_in[15] ;
 wire \alu_in[16] ;
 wire \alu_in[17] ;
 wire \alu_in[18] ;
 wire \alu_in[19] ;
 wire \alu_in[1] ;
 wire \alu_in[20] ;
 wire \alu_in[21] ;
 wire \alu_in[22] ;
 wire \alu_in[23] ;
 wire \alu_in[24] ;
 wire \alu_in[25] ;
 wire \alu_in[26] ;
 wire \alu_in[27] ;
 wire \alu_in[28] ;
 wire \alu_in[29] ;
 wire \alu_in[2] ;
 wire \alu_in[30] ;
 wire \alu_in[31] ;
 wire \alu_in[32] ;
 wire \alu_in[33] ;
 wire \alu_in[34] ;
 wire \alu_in[35] ;
 wire \alu_in[36] ;
 wire \alu_in[37] ;
 wire \alu_in[38] ;
 wire \alu_in[39] ;
 wire \alu_in[3] ;
 wire \alu_in[40] ;
 wire \alu_in[41] ;
 wire \alu_in[42] ;
 wire \alu_in[43] ;
 wire \alu_in[44] ;
 wire \alu_in[45] ;
 wire \alu_in[46] ;
 wire \alu_in[47] ;
 wire \alu_in[48] ;
 wire \alu_in[49] ;
 wire \alu_in[4] ;
 wire \alu_in[50] ;
 wire \alu_in[51] ;
 wire \alu_in[52] ;
 wire \alu_in[53] ;
 wire \alu_in[54] ;
 wire \alu_in[55] ;
 wire \alu_in[56] ;
 wire \alu_in[57] ;
 wire \alu_in[58] ;
 wire \alu_in[59] ;
 wire \alu_in[5] ;
 wire \alu_in[60] ;
 wire \alu_in[61] ;
 wire \alu_in[62] ;
 wire \alu_in[63] ;
 wire \alu_in[64] ;
 wire \alu_in[65] ;
 wire \alu_in[6] ;
 wire \alu_in[7] ;
 wire \alu_in[8] ;
 wire \alu_in[9] ;
 wire \alu_out[0] ;
 wire \alu_out[10] ;
 wire \alu_out[11] ;
 wire \alu_out[12] ;
 wire \alu_out[13] ;
 wire \alu_out[14] ;
 wire \alu_out[15] ;
 wire \alu_out[16] ;
 wire \alu_out[17] ;
 wire \alu_out[18] ;
 wire \alu_out[19] ;
 wire \alu_out[1] ;
 wire \alu_out[20] ;
 wire \alu_out[21] ;
 wire \alu_out[22] ;
 wire \alu_out[23] ;
 wire \alu_out[24] ;
 wire \alu_out[25] ;
 wire \alu_out[26] ;
 wire \alu_out[27] ;
 wire \alu_out[28] ;
 wire \alu_out[29] ;
 wire \alu_out[2] ;
 wire \alu_out[30] ;
 wire \alu_out[31] ;
 wire \alu_out[32] ;
 wire \alu_out[33] ;
 wire \alu_out[34] ;
 wire \alu_out[35] ;
 wire \alu_out[3] ;
 wire \alu_out[4] ;
 wire \alu_out[5] ;
 wire \alu_out[6] ;
 wire \alu_out[7] ;
 wire \alu_out[8] ;
 wire \alu_out[9] ;
 wire \dffram_in[0] ;
 wire \dffram_in[10] ;
 wire \dffram_in[11] ;
 wire \dffram_in[12] ;
 wire \dffram_in[13] ;
 wire \dffram_in[14] ;
 wire \dffram_in[15] ;
 wire \dffram_in[16] ;
 wire \dffram_in[17] ;
 wire \dffram_in[18] ;
 wire \dffram_in[19] ;
 wire \dffram_in[1] ;
 wire \dffram_in[20] ;
 wire \dffram_in[21] ;
 wire \dffram_in[22] ;
 wire \dffram_in[23] ;
 wire \dffram_in[24] ;
 wire \dffram_in[25] ;
 wire \dffram_in[26] ;
 wire \dffram_in[27] ;
 wire \dffram_in[28] ;
 wire \dffram_in[29] ;
 wire \dffram_in[2] ;
 wire \dffram_in[30] ;
 wire \dffram_in[31] ;
 wire \dffram_in[32] ;
 wire \dffram_in[33] ;
 wire \dffram_in[34] ;
 wire \dffram_in[35] ;
 wire \dffram_in[36] ;
 wire \dffram_in[37] ;
 wire \dffram_in[38] ;
 wire \dffram_in[39] ;
 wire \dffram_in[3] ;
 wire \dffram_in[40] ;
 wire \dffram_in[41] ;
 wire \dffram_in[42] ;
 wire \dffram_in[43] ;
 wire \dffram_in[44] ;
 wire \dffram_in[45] ;
 wire \dffram_in[46] ;
 wire \dffram_in[47] ;
 wire \dffram_in[48] ;
 wire \dffram_in[49] ;
 wire \dffram_in[4] ;
 wire \dffram_in[50] ;
 wire \dffram_in[51] ;
 wire \dffram_in[52] ;
 wire \dffram_in[53] ;
 wire \dffram_in[54] ;
 wire \dffram_in[55] ;
 wire \dffram_in[56] ;
 wire \dffram_in[57] ;
 wire \dffram_in[58] ;
 wire \dffram_in[59] ;
 wire \dffram_in[5] ;
 wire \dffram_in[60] ;
 wire \dffram_in[61] ;
 wire \dffram_in[62] ;
 wire \dffram_in[63] ;
 wire \dffram_in[6] ;
 wire \dffram_in[7] ;
 wire \dffram_in[8] ;
 wire \dffram_in[9] ;
 wire \dffram_out[0] ;
 wire \dffram_out[10] ;
 wire \dffram_out[11] ;
 wire \dffram_out[12] ;
 wire \dffram_out[13] ;
 wire \dffram_out[14] ;
 wire \dffram_out[15] ;
 wire \dffram_out[16] ;
 wire \dffram_out[17] ;
 wire \dffram_out[18] ;
 wire \dffram_out[19] ;
 wire \dffram_out[1] ;
 wire \dffram_out[20] ;
 wire \dffram_out[21] ;
 wire \dffram_out[22] ;
 wire \dffram_out[23] ;
 wire \dffram_out[24] ;
 wire \dffram_out[25] ;
 wire \dffram_out[26] ;
 wire \dffram_out[27] ;
 wire \dffram_out[28] ;
 wire \dffram_out[29] ;
 wire \dffram_out[2] ;
 wire \dffram_out[30] ;
 wire \dffram_out[31] ;
 wire \dffram_out[3] ;
 wire \dffram_out[4] ;
 wire \dffram_out[5] ;
 wire \dffram_out[6] ;
 wire \dffram_out[7] ;
 wire \dffram_out[8] ;
 wire \dffram_out[9] ;
 wire \dffram_ram_addr[0] ;
 wire \dffram_ram_addr[1] ;
 wire \dffram_ram_addr[2] ;
 wire \dffram_ram_addr[3] ;
 wire \dffram_ram_addr[4] ;
 wire \dffram_ram_addr[5] ;
 wire \dffram_ram_addr[6] ;
 wire \dffram_ram_addr[7] ;
 wire \dffram_ram_addr[8] ;
 wire \dffram_ram_din[0] ;
 wire \dffram_ram_din[10] ;
 wire \dffram_ram_din[11] ;
 wire \dffram_ram_din[12] ;
 wire \dffram_ram_din[13] ;
 wire \dffram_ram_din[14] ;
 wire \dffram_ram_din[15] ;
 wire \dffram_ram_din[16] ;
 wire \dffram_ram_din[17] ;
 wire \dffram_ram_din[18] ;
 wire \dffram_ram_din[19] ;
 wire \dffram_ram_din[1] ;
 wire \dffram_ram_din[20] ;
 wire \dffram_ram_din[21] ;
 wire \dffram_ram_din[22] ;
 wire \dffram_ram_din[23] ;
 wire \dffram_ram_din[24] ;
 wire \dffram_ram_din[25] ;
 wire \dffram_ram_din[26] ;
 wire \dffram_ram_din[27] ;
 wire \dffram_ram_din[28] ;
 wire \dffram_ram_din[29] ;
 wire \dffram_ram_din[2] ;
 wire \dffram_ram_din[30] ;
 wire \dffram_ram_din[31] ;
 wire \dffram_ram_din[3] ;
 wire \dffram_ram_din[4] ;
 wire \dffram_ram_din[5] ;
 wire \dffram_ram_din[6] ;
 wire \dffram_ram_din[7] ;
 wire \dffram_ram_din[8] ;
 wire \dffram_ram_din[9] ;
 wire \dffram_ram_dout[0] ;
 wire \dffram_ram_dout[10] ;
 wire \dffram_ram_dout[11] ;
 wire \dffram_ram_dout[12] ;
 wire \dffram_ram_dout[13] ;
 wire \dffram_ram_dout[14] ;
 wire \dffram_ram_dout[15] ;
 wire \dffram_ram_dout[16] ;
 wire \dffram_ram_dout[17] ;
 wire \dffram_ram_dout[18] ;
 wire \dffram_ram_dout[19] ;
 wire \dffram_ram_dout[1] ;
 wire \dffram_ram_dout[20] ;
 wire \dffram_ram_dout[21] ;
 wire \dffram_ram_dout[22] ;
 wire \dffram_ram_dout[23] ;
 wire \dffram_ram_dout[24] ;
 wire \dffram_ram_dout[25] ;
 wire \dffram_ram_dout[26] ;
 wire \dffram_ram_dout[27] ;
 wire \dffram_ram_dout[28] ;
 wire \dffram_ram_dout[29] ;
 wire \dffram_ram_dout[2] ;
 wire \dffram_ram_dout[30] ;
 wire \dffram_ram_dout[31] ;
 wire \dffram_ram_dout[3] ;
 wire \dffram_ram_dout[4] ;
 wire \dffram_ram_dout[5] ;
 wire \dffram_ram_dout[6] ;
 wire \dffram_ram_dout[7] ;
 wire \dffram_ram_dout[8] ;
 wire \dffram_ram_dout[9] ;
 wire dffram_ram_en;
 wire \dffram_ram_we[0] ;
 wire \dffram_ram_we[1] ;
 wire \dffram_ram_we[2] ;
 wire \dffram_ram_we[3] ;
 wire \ecc_in[0] ;
 wire \ecc_in[10] ;
 wire \ecc_in[11] ;
 wire \ecc_in[12] ;
 wire \ecc_in[13] ;
 wire \ecc_in[14] ;
 wire \ecc_in[15] ;
 wire \ecc_in[16] ;
 wire \ecc_in[17] ;
 wire \ecc_in[18] ;
 wire \ecc_in[19] ;
 wire \ecc_in[1] ;
 wire \ecc_in[20] ;
 wire \ecc_in[21] ;
 wire \ecc_in[22] ;
 wire \ecc_in[23] ;
 wire \ecc_in[24] ;
 wire \ecc_in[25] ;
 wire \ecc_in[26] ;
 wire \ecc_in[27] ;
 wire \ecc_in[28] ;
 wire \ecc_in[29] ;
 wire \ecc_in[2] ;
 wire \ecc_in[30] ;
 wire \ecc_in[31] ;
 wire \ecc_in[32] ;
 wire \ecc_in[33] ;
 wire \ecc_in[34] ;
 wire \ecc_in[35] ;
 wire \ecc_in[36] ;
 wire \ecc_in[37] ;
 wire \ecc_in[38] ;
 wire \ecc_in[39] ;
 wire \ecc_in[3] ;
 wire \ecc_in[40] ;
 wire \ecc_in[41] ;
 wire \ecc_in[42] ;
 wire \ecc_in[43] ;
 wire \ecc_in[44] ;
 wire \ecc_in[45] ;
 wire \ecc_in[46] ;
 wire \ecc_in[47] ;
 wire \ecc_in[48] ;
 wire \ecc_in[49] ;
 wire \ecc_in[4] ;
 wire \ecc_in[50] ;
 wire \ecc_in[51] ;
 wire \ecc_in[52] ;
 wire \ecc_in[53] ;
 wire \ecc_in[54] ;
 wire \ecc_in[55] ;
 wire \ecc_in[56] ;
 wire \ecc_in[57] ;
 wire \ecc_in[58] ;
 wire \ecc_in[59] ;
 wire \ecc_in[5] ;
 wire \ecc_in[60] ;
 wire \ecc_in[61] ;
 wire \ecc_in[62] ;
 wire \ecc_in[63] ;
 wire \ecc_in[6] ;
 wire \ecc_in[7] ;
 wire \ecc_in[8] ;
 wire \ecc_in[9] ;
 wire \ecc_out[0] ;
 wire \ecc_out[10] ;
 wire \ecc_out[11] ;
 wire \ecc_out[12] ;
 wire \ecc_out[13] ;
 wire \ecc_out[14] ;
 wire \ecc_out[15] ;
 wire \ecc_out[16] ;
 wire \ecc_out[17] ;
 wire \ecc_out[18] ;
 wire \ecc_out[19] ;
 wire \ecc_out[1] ;
 wire \ecc_out[20] ;
 wire \ecc_out[21] ;
 wire \ecc_out[22] ;
 wire \ecc_out[23] ;
 wire \ecc_out[24] ;
 wire \ecc_out[25] ;
 wire \ecc_out[26] ;
 wire \ecc_out[27] ;
 wire \ecc_out[28] ;
 wire \ecc_out[29] ;
 wire \ecc_out[2] ;
 wire \ecc_out[30] ;
 wire \ecc_out[31] ;
 wire \ecc_out[32] ;
 wire \ecc_out[33] ;
 wire \ecc_out[34] ;
 wire \ecc_out[35] ;
 wire \ecc_out[3] ;
 wire \ecc_out[4] ;
 wire \ecc_out[5] ;
 wire \ecc_out[6] ;
 wire \ecc_out[7] ;
 wire \ecc_out[8] ;
 wire \ecc_out[9] ;
 wire \ecc_ram_addr[0] ;
 wire \ecc_ram_addr[1] ;
 wire \ecc_ram_addr[2] ;
 wire \ecc_ram_addr[3] ;
 wire \ecc_ram_addr[4] ;
 wire \ecc_ram_addr[5] ;
 wire \ecc_ram_addr[6] ;
 wire \ecc_ram_addr[7] ;
 wire \ecc_ram_addr[8] ;
 wire \ecc_ram_din[0] ;
 wire \ecc_ram_din[10] ;
 wire \ecc_ram_din[11] ;
 wire \ecc_ram_din[12] ;
 wire \ecc_ram_din[13] ;
 wire \ecc_ram_din[14] ;
 wire \ecc_ram_din[15] ;
 wire \ecc_ram_din[16] ;
 wire \ecc_ram_din[17] ;
 wire \ecc_ram_din[18] ;
 wire \ecc_ram_din[19] ;
 wire \ecc_ram_din[1] ;
 wire \ecc_ram_din[20] ;
 wire \ecc_ram_din[21] ;
 wire \ecc_ram_din[22] ;
 wire \ecc_ram_din[23] ;
 wire \ecc_ram_din[24] ;
 wire \ecc_ram_din[25] ;
 wire \ecc_ram_din[26] ;
 wire \ecc_ram_din[27] ;
 wire \ecc_ram_din[28] ;
 wire \ecc_ram_din[29] ;
 wire \ecc_ram_din[2] ;
 wire \ecc_ram_din[30] ;
 wire \ecc_ram_din[31] ;
 wire \ecc_ram_din[3] ;
 wire \ecc_ram_din[4] ;
 wire \ecc_ram_din[5] ;
 wire \ecc_ram_din[6] ;
 wire \ecc_ram_din[7] ;
 wire \ecc_ram_din[8] ;
 wire \ecc_ram_din[9] ;
 wire \ecc_ram_dout[0] ;
 wire \ecc_ram_dout[10] ;
 wire \ecc_ram_dout[11] ;
 wire \ecc_ram_dout[12] ;
 wire \ecc_ram_dout[13] ;
 wire \ecc_ram_dout[14] ;
 wire \ecc_ram_dout[15] ;
 wire \ecc_ram_dout[16] ;
 wire \ecc_ram_dout[17] ;
 wire \ecc_ram_dout[18] ;
 wire \ecc_ram_dout[19] ;
 wire \ecc_ram_dout[1] ;
 wire \ecc_ram_dout[20] ;
 wire \ecc_ram_dout[21] ;
 wire \ecc_ram_dout[22] ;
 wire \ecc_ram_dout[23] ;
 wire \ecc_ram_dout[24] ;
 wire \ecc_ram_dout[25] ;
 wire \ecc_ram_dout[26] ;
 wire \ecc_ram_dout[27] ;
 wire \ecc_ram_dout[28] ;
 wire \ecc_ram_dout[29] ;
 wire \ecc_ram_dout[2] ;
 wire \ecc_ram_dout[30] ;
 wire \ecc_ram_dout[31] ;
 wire \ecc_ram_dout[3] ;
 wire \ecc_ram_dout[4] ;
 wire \ecc_ram_dout[5] ;
 wire \ecc_ram_dout[6] ;
 wire \ecc_ram_dout[7] ;
 wire \ecc_ram_dout[8] ;
 wire \ecc_ram_dout[9] ;
 wire ecc_ram_en;
 wire \ecc_ram_we[0] ;
 wire \ecc_ram_we[1] ;
 wire \ecc_ram_we[2] ;
 wire \ecc_ram_we[3] ;
 wire \regfile_in[0] ;
 wire \regfile_in[10] ;
 wire \regfile_in[11] ;
 wire \regfile_in[12] ;
 wire \regfile_in[13] ;
 wire \regfile_in[14] ;
 wire \regfile_in[15] ;
 wire \regfile_in[16] ;
 wire \regfile_in[17] ;
 wire \regfile_in[18] ;
 wire \regfile_in[19] ;
 wire \regfile_in[1] ;
 wire \regfile_in[20] ;
 wire \regfile_in[21] ;
 wire \regfile_in[22] ;
 wire \regfile_in[23] ;
 wire \regfile_in[24] ;
 wire \regfile_in[25] ;
 wire \regfile_in[26] ;
 wire \regfile_in[27] ;
 wire \regfile_in[28] ;
 wire \regfile_in[29] ;
 wire \regfile_in[2] ;
 wire \regfile_in[30] ;
 wire \regfile_in[31] ;
 wire \regfile_in[32] ;
 wire \regfile_in[33] ;
 wire \regfile_in[34] ;
 wire \regfile_in[35] ;
 wire \regfile_in[36] ;
 wire \regfile_in[37] ;
 wire \regfile_in[38] ;
 wire \regfile_in[39] ;
 wire \regfile_in[3] ;
 wire \regfile_in[40] ;
 wire \regfile_in[41] ;
 wire \regfile_in[42] ;
 wire \regfile_in[43] ;
 wire \regfile_in[44] ;
 wire \regfile_in[45] ;
 wire \regfile_in[46] ;
 wire \regfile_in[47] ;
 wire \regfile_in[48] ;
 wire \regfile_in[49] ;
 wire \regfile_in[4] ;
 wire \regfile_in[50] ;
 wire \regfile_in[51] ;
 wire \regfile_in[52] ;
 wire \regfile_in[53] ;
 wire \regfile_in[54] ;
 wire \regfile_in[55] ;
 wire \regfile_in[56] ;
 wire \regfile_in[57] ;
 wire \regfile_in[58] ;
 wire \regfile_in[59] ;
 wire \regfile_in[5] ;
 wire \regfile_in[60] ;
 wire \regfile_in[61] ;
 wire \regfile_in[62] ;
 wire \regfile_in[63] ;
 wire \regfile_in[64] ;
 wire \regfile_in[65] ;
 wire \regfile_in[66] ;
 wire \regfile_in[67] ;
 wire \regfile_in[68] ;
 wire \regfile_in[69] ;
 wire \regfile_in[6] ;
 wire \regfile_in[70] ;
 wire \regfile_in[71] ;
 wire \regfile_in[72] ;
 wire \regfile_in[73] ;
 wire \regfile_in[74] ;
 wire \regfile_in[75] ;
 wire \regfile_in[76] ;
 wire \regfile_in[7] ;
 wire \regfile_in[8] ;
 wire \regfile_in[9] ;
 wire \regfile_out[0] ;
 wire \regfile_out[10] ;
 wire \regfile_out[11] ;
 wire \regfile_out[12] ;
 wire \regfile_out[13] ;
 wire \regfile_out[14] ;
 wire \regfile_out[15] ;
 wire \regfile_out[16] ;
 wire \regfile_out[17] ;
 wire \regfile_out[18] ;
 wire \regfile_out[19] ;
 wire \regfile_out[1] ;
 wire \regfile_out[20] ;
 wire \regfile_out[21] ;
 wire \regfile_out[22] ;
 wire \regfile_out[23] ;
 wire \regfile_out[24] ;
 wire \regfile_out[25] ;
 wire \regfile_out[26] ;
 wire \regfile_out[27] ;
 wire \regfile_out[28] ;
 wire \regfile_out[29] ;
 wire \regfile_out[2] ;
 wire \regfile_out[30] ;
 wire \regfile_out[31] ;
 wire \regfile_out[32] ;
 wire \regfile_out[33] ;
 wire \regfile_out[34] ;
 wire \regfile_out[35] ;
 wire \regfile_out[36] ;
 wire \regfile_out[37] ;
 wire \regfile_out[38] ;
 wire \regfile_out[39] ;
 wire \regfile_out[3] ;
 wire \regfile_out[40] ;
 wire \regfile_out[41] ;
 wire \regfile_out[42] ;
 wire \regfile_out[43] ;
 wire \regfile_out[44] ;
 wire \regfile_out[45] ;
 wire \regfile_out[46] ;
 wire \regfile_out[47] ;
 wire \regfile_out[48] ;
 wire \regfile_out[49] ;
 wire \regfile_out[4] ;
 wire \regfile_out[50] ;
 wire \regfile_out[51] ;
 wire \regfile_out[52] ;
 wire \regfile_out[53] ;
 wire \regfile_out[54] ;
 wire \regfile_out[55] ;
 wire \regfile_out[56] ;
 wire \regfile_out[57] ;
 wire \regfile_out[58] ;
 wire \regfile_out[59] ;
 wire \regfile_out[5] ;
 wire \regfile_out[60] ;
 wire \regfile_out[61] ;
 wire \regfile_out[62] ;
 wire \regfile_out[63] ;
 wire \regfile_out[6] ;
 wire \regfile_out[7] ;
 wire \regfile_out[8] ;
 wire \regfile_out[9] ;

 alu_wrapper u_alu (.vccd1(vccd1),
    .vssd1(vssd1),
    .macro_in({\alu_in[65] ,
    \alu_in[64] ,
    \alu_in[63] ,
    \alu_in[62] ,
    \alu_in[61] ,
    \alu_in[60] ,
    \alu_in[59] ,
    \alu_in[58] ,
    \alu_in[57] ,
    \alu_in[56] ,
    \alu_in[55] ,
    \alu_in[54] ,
    \alu_in[53] ,
    \alu_in[52] ,
    \alu_in[51] ,
    \alu_in[50] ,
    \alu_in[49] ,
    \alu_in[48] ,
    \alu_in[47] ,
    \alu_in[46] ,
    \alu_in[45] ,
    \alu_in[44] ,
    \alu_in[43] ,
    \alu_in[42] ,
    \alu_in[41] ,
    \alu_in[40] ,
    \alu_in[39] ,
    \alu_in[38] ,
    \alu_in[37] ,
    \alu_in[36] ,
    \alu_in[35] ,
    \alu_in[34] ,
    \alu_in[33] ,
    \alu_in[32] ,
    \alu_in[31] ,
    \alu_in[30] ,
    \alu_in[29] ,
    \alu_in[28] ,
    \alu_in[27] ,
    \alu_in[26] ,
    \alu_in[25] ,
    \alu_in[24] ,
    \alu_in[23] ,
    \alu_in[22] ,
    \alu_in[21] ,
    \alu_in[20] ,
    \alu_in[19] ,
    \alu_in[18] ,
    \alu_in[17] ,
    \alu_in[16] ,
    \alu_in[15] ,
    \alu_in[14] ,
    \alu_in[13] ,
    \alu_in[12] ,
    \alu_in[11] ,
    \alu_in[10] ,
    \alu_in[9] ,
    \alu_in[8] ,
    \alu_in[7] ,
    \alu_in[6] ,
    \alu_in[5] ,
    \alu_in[4] ,
    \alu_in[3] ,
    \alu_in[2] ,
    \alu_in[1] ,
    \alu_in[0] }),
    .macro_out({\alu_out[35] ,
    \alu_out[34] ,
    \alu_out[33] ,
    \alu_out[32] ,
    \alu_out[31] ,
    \alu_out[30] ,
    \alu_out[29] ,
    \alu_out[28] ,
    \alu_out[27] ,
    \alu_out[26] ,
    \alu_out[25] ,
    \alu_out[24] ,
    \alu_out[23] ,
    \alu_out[22] ,
    \alu_out[21] ,
    \alu_out[20] ,
    \alu_out[19] ,
    \alu_out[18] ,
    \alu_out[17] ,
    \alu_out[16] ,
    \alu_out[15] ,
    \alu_out[14] ,
    \alu_out[13] ,
    \alu_out[12] ,
    \alu_out[11] ,
    \alu_out[10] ,
    \alu_out[9] ,
    \alu_out[8] ,
    \alu_out[7] ,
    \alu_out[6] ,
    \alu_out[5] ,
    \alu_out[4] ,
    \alu_out[3] ,
    \alu_out[2] ,
    \alu_out[1] ,
    \alu_out[0] }));
 dffram_project u_dffram_ctrl (.ram_en(dffram_ram_en),
    .vccd1(vccd1),
    .vssd1(vssd1),
    .la_data_in({\dffram_in[63] ,
    \dffram_in[62] ,
    \dffram_in[61] ,
    \dffram_in[60] ,
    \dffram_in[59] ,
    \dffram_in[58] ,
    \dffram_in[57] ,
    \dffram_in[56] ,
    \dffram_in[55] ,
    \dffram_in[54] ,
    \dffram_in[53] ,
    \dffram_in[52] ,
    \dffram_in[51] ,
    \dffram_in[50] ,
    \dffram_in[49] ,
    \dffram_in[48] ,
    \dffram_in[47] ,
    \dffram_in[46] ,
    \dffram_in[45] ,
    \dffram_in[44] ,
    \dffram_in[43] ,
    \dffram_in[42] ,
    \dffram_in[41] ,
    \dffram_in[40] ,
    \dffram_in[39] ,
    \dffram_in[38] ,
    \dffram_in[37] ,
    \dffram_in[36] ,
    \dffram_in[35] ,
    \dffram_in[34] ,
    \dffram_in[33] ,
    \dffram_in[32] ,
    \dffram_in[31] ,
    \dffram_in[30] ,
    \dffram_in[29] ,
    \dffram_in[28] ,
    \dffram_in[27] ,
    \dffram_in[26] ,
    \dffram_in[25] ,
    \dffram_in[24] ,
    \dffram_in[23] ,
    \dffram_in[22] ,
    \dffram_in[21] ,
    \dffram_in[20] ,
    \dffram_in[19] ,
    \dffram_in[18] ,
    \dffram_in[17] ,
    \dffram_in[16] ,
    \dffram_in[15] ,
    \dffram_in[14] ,
    \dffram_in[13] ,
    \dffram_in[12] ,
    \dffram_in[11] ,
    \dffram_in[10] ,
    \dffram_in[9] ,
    \dffram_in[8] ,
    \dffram_in[7] ,
    \dffram_in[6] ,
    \dffram_in[5] ,
    \dffram_in[4] ,
    \dffram_in[3] ,
    \dffram_in[2] ,
    \dffram_in[1] ,
    \dffram_in[0] }),
    .la_data_out({\dffram_out[31] ,
    \dffram_out[30] ,
    \dffram_out[29] ,
    \dffram_out[28] ,
    \dffram_out[27] ,
    \dffram_out[26] ,
    \dffram_out[25] ,
    \dffram_out[24] ,
    \dffram_out[23] ,
    \dffram_out[22] ,
    \dffram_out[21] ,
    \dffram_out[20] ,
    \dffram_out[19] ,
    \dffram_out[18] ,
    \dffram_out[17] ,
    \dffram_out[16] ,
    \dffram_out[15] ,
    \dffram_out[14] ,
    \dffram_out[13] ,
    \dffram_out[12] ,
    \dffram_out[11] ,
    \dffram_out[10] ,
    \dffram_out[9] ,
    \dffram_out[8] ,
    \dffram_out[7] ,
    \dffram_out[6] ,
    \dffram_out[5] ,
    \dffram_out[4] ,
    \dffram_out[3] ,
    \dffram_out[2] ,
    \dffram_out[1] ,
    \dffram_out[0] }),
    .ram_addr({\dffram_ram_addr[8] ,
    \dffram_ram_addr[7] ,
    \dffram_ram_addr[6] ,
    \dffram_ram_addr[5] ,
    \dffram_ram_addr[4] ,
    \dffram_ram_addr[3] ,
    \dffram_ram_addr[2] ,
    \dffram_ram_addr[1] ,
    \dffram_ram_addr[0] }),
    .ram_din({\dffram_ram_din[31] ,
    \dffram_ram_din[30] ,
    \dffram_ram_din[29] ,
    \dffram_ram_din[28] ,
    \dffram_ram_din[27] ,
    \dffram_ram_din[26] ,
    \dffram_ram_din[25] ,
    \dffram_ram_din[24] ,
    \dffram_ram_din[23] ,
    \dffram_ram_din[22] ,
    \dffram_ram_din[21] ,
    \dffram_ram_din[20] ,
    \dffram_ram_din[19] ,
    \dffram_ram_din[18] ,
    \dffram_ram_din[17] ,
    \dffram_ram_din[16] ,
    \dffram_ram_din[15] ,
    \dffram_ram_din[14] ,
    \dffram_ram_din[13] ,
    \dffram_ram_din[12] ,
    \dffram_ram_din[11] ,
    \dffram_ram_din[10] ,
    \dffram_ram_din[9] ,
    \dffram_ram_din[8] ,
    \dffram_ram_din[7] ,
    \dffram_ram_din[6] ,
    \dffram_ram_din[5] ,
    \dffram_ram_din[4] ,
    \dffram_ram_din[3] ,
    \dffram_ram_din[2] ,
    \dffram_ram_din[1] ,
    \dffram_ram_din[0] }),
    .ram_dout({\dffram_ram_dout[31] ,
    \dffram_ram_dout[30] ,
    \dffram_ram_dout[29] ,
    \dffram_ram_dout[28] ,
    \dffram_ram_dout[27] ,
    \dffram_ram_dout[26] ,
    \dffram_ram_dout[25] ,
    \dffram_ram_dout[24] ,
    \dffram_ram_dout[23] ,
    \dffram_ram_dout[22] ,
    \dffram_ram_dout[21] ,
    \dffram_ram_dout[20] ,
    \dffram_ram_dout[19] ,
    \dffram_ram_dout[18] ,
    \dffram_ram_dout[17] ,
    \dffram_ram_dout[16] ,
    \dffram_ram_dout[15] ,
    \dffram_ram_dout[14] ,
    \dffram_ram_dout[13] ,
    \dffram_ram_dout[12] ,
    \dffram_ram_dout[11] ,
    \dffram_ram_dout[10] ,
    \dffram_ram_dout[9] ,
    \dffram_ram_dout[8] ,
    \dffram_ram_dout[7] ,
    \dffram_ram_dout[6] ,
    \dffram_ram_dout[5] ,
    \dffram_ram_dout[4] ,
    \dffram_ram_dout[3] ,
    \dffram_ram_dout[2] ,
    \dffram_ram_dout[1] ,
    \dffram_ram_dout[0] }),
    .ram_we({\dffram_ram_we[3] ,
    \dffram_ram_we[2] ,
    \dffram_ram_we[1] ,
    \dffram_ram_we[0] }));
 DFFRAM512x32 u_dffram_ram (.CLK(wb_clk_i),
    .EN0(dffram_ram_en),
    .VGND(vssd1),
    .VPWR(vccd1),
    .A0({\dffram_ram_addr[8] ,
    \dffram_ram_addr[7] ,
    \dffram_ram_addr[6] ,
    \dffram_ram_addr[5] ,
    \dffram_ram_addr[4] ,
    \dffram_ram_addr[3] ,
    \dffram_ram_addr[2] ,
    \dffram_ram_addr[1] ,
    \dffram_ram_addr[0] }),
    .Di0({\dffram_ram_din[31] ,
    \dffram_ram_din[30] ,
    \dffram_ram_din[29] ,
    \dffram_ram_din[28] ,
    \dffram_ram_din[27] ,
    \dffram_ram_din[26] ,
    \dffram_ram_din[25] ,
    \dffram_ram_din[24] ,
    \dffram_ram_din[23] ,
    \dffram_ram_din[22] ,
    \dffram_ram_din[21] ,
    \dffram_ram_din[20] ,
    \dffram_ram_din[19] ,
    \dffram_ram_din[18] ,
    \dffram_ram_din[17] ,
    \dffram_ram_din[16] ,
    \dffram_ram_din[15] ,
    \dffram_ram_din[14] ,
    \dffram_ram_din[13] ,
    \dffram_ram_din[12] ,
    \dffram_ram_din[11] ,
    \dffram_ram_din[10] ,
    \dffram_ram_din[9] ,
    \dffram_ram_din[8] ,
    \dffram_ram_din[7] ,
    \dffram_ram_din[6] ,
    \dffram_ram_din[5] ,
    \dffram_ram_din[4] ,
    \dffram_ram_din[3] ,
    \dffram_ram_din[2] ,
    \dffram_ram_din[1] ,
    \dffram_ram_din[0] }),
    .Do0({\dffram_ram_dout[31] ,
    \dffram_ram_dout[30] ,
    \dffram_ram_dout[29] ,
    \dffram_ram_dout[28] ,
    \dffram_ram_dout[27] ,
    \dffram_ram_dout[26] ,
    \dffram_ram_dout[25] ,
    \dffram_ram_dout[24] ,
    \dffram_ram_dout[23] ,
    \dffram_ram_dout[22] ,
    \dffram_ram_dout[21] ,
    \dffram_ram_dout[20] ,
    \dffram_ram_dout[19] ,
    \dffram_ram_dout[18] ,
    \dffram_ram_dout[17] ,
    \dffram_ram_dout[16] ,
    \dffram_ram_dout[15] ,
    \dffram_ram_dout[14] ,
    \dffram_ram_dout[13] ,
    \dffram_ram_dout[12] ,
    \dffram_ram_dout[11] ,
    \dffram_ram_dout[10] ,
    \dffram_ram_dout[9] ,
    \dffram_ram_dout[8] ,
    \dffram_ram_dout[7] ,
    \dffram_ram_dout[6] ,
    \dffram_ram_dout[5] ,
    \dffram_ram_dout[4] ,
    \dffram_ram_dout[3] ,
    \dffram_ram_dout[2] ,
    \dffram_ram_dout[1] ,
    \dffram_ram_dout[0] }),
    .WE0({\dffram_ram_we[3] ,
    \dffram_ram_we[2] ,
    \dffram_ram_we[1] ,
    \dffram_ram_we[0] }));
 dffram_project_ecc u_ecc_dffram_ctrl (.clk(wb_clk_i),
    .ram_en(ecc_ram_en),
    .vccd1(vccd1),
    .vssd1(vssd1),
    .la_data_in({\ecc_in[63] ,
    \ecc_in[62] ,
    \ecc_in[61] ,
    \ecc_in[60] ,
    \ecc_in[59] ,
    \ecc_in[58] ,
    \ecc_in[57] ,
    \ecc_in[56] ,
    \ecc_in[55] ,
    \ecc_in[54] ,
    \ecc_in[53] ,
    \ecc_in[52] ,
    \ecc_in[51] ,
    \ecc_in[50] ,
    \ecc_in[49] ,
    \ecc_in[48] ,
    \ecc_in[47] ,
    \ecc_in[46] ,
    \ecc_in[45] ,
    \ecc_in[44] ,
    \ecc_in[43] ,
    \ecc_in[42] ,
    \ecc_in[41] ,
    \ecc_in[40] ,
    \ecc_in[39] ,
    \ecc_in[38] ,
    \ecc_in[37] ,
    \ecc_in[36] ,
    \ecc_in[35] ,
    \ecc_in[34] ,
    \ecc_in[33] ,
    \ecc_in[32] ,
    \ecc_in[31] ,
    \ecc_in[30] ,
    \ecc_in[29] ,
    \ecc_in[28] ,
    \ecc_in[27] ,
    \ecc_in[26] ,
    \ecc_in[25] ,
    \ecc_in[24] ,
    \ecc_in[23] ,
    \ecc_in[22] ,
    \ecc_in[21] ,
    \ecc_in[20] ,
    \ecc_in[19] ,
    \ecc_in[18] ,
    \ecc_in[17] ,
    \ecc_in[16] ,
    \ecc_in[15] ,
    \ecc_in[14] ,
    \ecc_in[13] ,
    \ecc_in[12] ,
    \ecc_in[11] ,
    \ecc_in[10] ,
    \ecc_in[9] ,
    \ecc_in[8] ,
    \ecc_in[7] ,
    \ecc_in[6] ,
    \ecc_in[5] ,
    \ecc_in[4] ,
    \ecc_in[3] ,
    \ecc_in[2] ,
    \ecc_in[1] ,
    \ecc_in[0] }),
    .la_data_out({\ecc_out[35] ,
    \ecc_out[34] ,
    \ecc_out[33] ,
    \ecc_out[32] ,
    \ecc_out[31] ,
    \ecc_out[30] ,
    \ecc_out[29] ,
    \ecc_out[28] ,
    \ecc_out[27] ,
    \ecc_out[26] ,
    \ecc_out[25] ,
    \ecc_out[24] ,
    \ecc_out[23] ,
    \ecc_out[22] ,
    \ecc_out[21] ,
    \ecc_out[20] ,
    \ecc_out[19] ,
    \ecc_out[18] ,
    \ecc_out[17] ,
    \ecc_out[16] ,
    \ecc_out[15] ,
    \ecc_out[14] ,
    \ecc_out[13] ,
    \ecc_out[12] ,
    \ecc_out[11] ,
    \ecc_out[10] ,
    \ecc_out[9] ,
    \ecc_out[8] ,
    \ecc_out[7] ,
    \ecc_out[6] ,
    \ecc_out[5] ,
    \ecc_out[4] ,
    \ecc_out[3] ,
    \ecc_out[2] ,
    \ecc_out[1] ,
    \ecc_out[0] }),
    .ram_addr({\ecc_ram_addr[8] ,
    \ecc_ram_addr[7] ,
    \ecc_ram_addr[6] ,
    \ecc_ram_addr[5] ,
    \ecc_ram_addr[4] ,
    \ecc_ram_addr[3] ,
    \ecc_ram_addr[2] ,
    \ecc_ram_addr[1] ,
    \ecc_ram_addr[0] }),
    .ram_din({\ecc_ram_din[31] ,
    \ecc_ram_din[30] ,
    \ecc_ram_din[29] ,
    \ecc_ram_din[28] ,
    \ecc_ram_din[27] ,
    \ecc_ram_din[26] ,
    \ecc_ram_din[25] ,
    \ecc_ram_din[24] ,
    \ecc_ram_din[23] ,
    \ecc_ram_din[22] ,
    \ecc_ram_din[21] ,
    \ecc_ram_din[20] ,
    \ecc_ram_din[19] ,
    \ecc_ram_din[18] ,
    \ecc_ram_din[17] ,
    \ecc_ram_din[16] ,
    \ecc_ram_din[15] ,
    \ecc_ram_din[14] ,
    \ecc_ram_din[13] ,
    \ecc_ram_din[12] ,
    \ecc_ram_din[11] ,
    \ecc_ram_din[10] ,
    \ecc_ram_din[9] ,
    \ecc_ram_din[8] ,
    \ecc_ram_din[7] ,
    \ecc_ram_din[6] ,
    \ecc_ram_din[5] ,
    \ecc_ram_din[4] ,
    \ecc_ram_din[3] ,
    \ecc_ram_din[2] ,
    \ecc_ram_din[1] ,
    \ecc_ram_din[0] }),
    .ram_dout({\ecc_ram_dout[31] ,
    \ecc_ram_dout[30] ,
    \ecc_ram_dout[29] ,
    \ecc_ram_dout[28] ,
    \ecc_ram_dout[27] ,
    \ecc_ram_dout[26] ,
    \ecc_ram_dout[25] ,
    \ecc_ram_dout[24] ,
    \ecc_ram_dout[23] ,
    \ecc_ram_dout[22] ,
    \ecc_ram_dout[21] ,
    \ecc_ram_dout[20] ,
    \ecc_ram_dout[19] ,
    \ecc_ram_dout[18] ,
    \ecc_ram_dout[17] ,
    \ecc_ram_dout[16] ,
    \ecc_ram_dout[15] ,
    \ecc_ram_dout[14] ,
    \ecc_ram_dout[13] ,
    \ecc_ram_dout[12] ,
    \ecc_ram_dout[11] ,
    \ecc_ram_dout[10] ,
    \ecc_ram_dout[9] ,
    \ecc_ram_dout[8] ,
    \ecc_ram_dout[7] ,
    \ecc_ram_dout[6] ,
    \ecc_ram_dout[5] ,
    \ecc_ram_dout[4] ,
    \ecc_ram_dout[3] ,
    \ecc_ram_dout[2] ,
    \ecc_ram_dout[1] ,
    \ecc_ram_dout[0] }),
    .ram_we({\ecc_ram_we[3] ,
    \ecc_ram_we[2] ,
    \ecc_ram_we[1] ,
    \ecc_ram_we[0] }));
 DFFRAM512x32 u_ecc_dffram_ram (.CLK(wb_clk_i),
    .EN0(ecc_ram_en),
    .VGND(vssd1),
    .VPWR(vccd1),
    .A0({\ecc_ram_addr[8] ,
    \ecc_ram_addr[7] ,
    \ecc_ram_addr[6] ,
    \ecc_ram_addr[5] ,
    \ecc_ram_addr[4] ,
    \ecc_ram_addr[3] ,
    \ecc_ram_addr[2] ,
    \ecc_ram_addr[1] ,
    \ecc_ram_addr[0] }),
    .Di0({\ecc_ram_din[31] ,
    \ecc_ram_din[30] ,
    \ecc_ram_din[29] ,
    \ecc_ram_din[28] ,
    \ecc_ram_din[27] ,
    \ecc_ram_din[26] ,
    \ecc_ram_din[25] ,
    \ecc_ram_din[24] ,
    \ecc_ram_din[23] ,
    \ecc_ram_din[22] ,
    \ecc_ram_din[21] ,
    \ecc_ram_din[20] ,
    \ecc_ram_din[19] ,
    \ecc_ram_din[18] ,
    \ecc_ram_din[17] ,
    \ecc_ram_din[16] ,
    \ecc_ram_din[15] ,
    \ecc_ram_din[14] ,
    \ecc_ram_din[13] ,
    \ecc_ram_din[12] ,
    \ecc_ram_din[11] ,
    \ecc_ram_din[10] ,
    \ecc_ram_din[9] ,
    \ecc_ram_din[8] ,
    \ecc_ram_din[7] ,
    \ecc_ram_din[6] ,
    \ecc_ram_din[5] ,
    \ecc_ram_din[4] ,
    \ecc_ram_din[3] ,
    \ecc_ram_din[2] ,
    \ecc_ram_din[1] ,
    \ecc_ram_din[0] }),
    .Do0({\ecc_ram_dout[31] ,
    \ecc_ram_dout[30] ,
    \ecc_ram_dout[29] ,
    \ecc_ram_dout[28] ,
    \ecc_ram_dout[27] ,
    \ecc_ram_dout[26] ,
    \ecc_ram_dout[25] ,
    \ecc_ram_dout[24] ,
    \ecc_ram_dout[23] ,
    \ecc_ram_dout[22] ,
    \ecc_ram_dout[21] ,
    \ecc_ram_dout[20] ,
    \ecc_ram_dout[19] ,
    \ecc_ram_dout[18] ,
    \ecc_ram_dout[17] ,
    \ecc_ram_dout[16] ,
    \ecc_ram_dout[15] ,
    \ecc_ram_dout[14] ,
    \ecc_ram_dout[13] ,
    \ecc_ram_dout[12] ,
    \ecc_ram_dout[11] ,
    \ecc_ram_dout[10] ,
    \ecc_ram_dout[9] ,
    \ecc_ram_dout[8] ,
    \ecc_ram_dout[7] ,
    \ecc_ram_dout[6] ,
    \ecc_ram_dout[5] ,
    \ecc_ram_dout[4] ,
    \ecc_ram_dout[3] ,
    \ecc_ram_dout[2] ,
    \ecc_ram_dout[1] ,
    \ecc_ram_dout[0] }),
    .WE0({\ecc_ram_we[3] ,
    \ecc_ram_we[2] ,
    \ecc_ram_we[1] ,
    \ecc_ram_we[0] }));
 regfile_wrapper u_regfile (.clk(wb_clk_i),
    .vccd1(vccd1),
    .vssd1(vssd1),
    .macro_in({\regfile_in[76] ,
    \regfile_in[75] ,
    \regfile_in[74] ,
    \regfile_in[73] ,
    \regfile_in[72] ,
    \regfile_in[71] ,
    \regfile_in[70] ,
    \regfile_in[69] ,
    \regfile_in[68] ,
    \regfile_in[67] ,
    \regfile_in[66] ,
    \regfile_in[65] ,
    \regfile_in[64] ,
    \regfile_in[63] ,
    \regfile_in[62] ,
    \regfile_in[61] ,
    \regfile_in[60] ,
    \regfile_in[59] ,
    \regfile_in[58] ,
    \regfile_in[57] ,
    \regfile_in[56] ,
    \regfile_in[55] ,
    \regfile_in[54] ,
    \regfile_in[53] ,
    \regfile_in[52] ,
    \regfile_in[51] ,
    \regfile_in[50] ,
    \regfile_in[49] ,
    \regfile_in[48] ,
    \regfile_in[47] ,
    \regfile_in[46] ,
    \regfile_in[45] ,
    \regfile_in[44] ,
    \regfile_in[43] ,
    \regfile_in[42] ,
    \regfile_in[41] ,
    \regfile_in[40] ,
    \regfile_in[39] ,
    \regfile_in[38] ,
    \regfile_in[37] ,
    \regfile_in[36] ,
    \regfile_in[35] ,
    \regfile_in[34] ,
    \regfile_in[33] ,
    \regfile_in[32] ,
    \regfile_in[31] ,
    \regfile_in[30] ,
    \regfile_in[29] ,
    \regfile_in[28] ,
    \regfile_in[27] ,
    \regfile_in[26] ,
    \regfile_in[25] ,
    \regfile_in[24] ,
    \regfile_in[23] ,
    \regfile_in[22] ,
    \regfile_in[21] ,
    \regfile_in[20] ,
    \regfile_in[19] ,
    \regfile_in[18] ,
    \regfile_in[17] ,
    \regfile_in[16] ,
    \regfile_in[15] ,
    \regfile_in[14] ,
    \regfile_in[13] ,
    \regfile_in[12] ,
    \regfile_in[11] ,
    \regfile_in[10] ,
    \regfile_in[9] ,
    \regfile_in[8] ,
    \regfile_in[7] ,
    \regfile_in[6] ,
    \regfile_in[5] ,
    \regfile_in[4] ,
    \regfile_in[3] ,
    \regfile_in[2] ,
    \regfile_in[1] ,
    \regfile_in[0] }),
    .macro_out({\regfile_out[63] ,
    \regfile_out[62] ,
    \regfile_out[61] ,
    \regfile_out[60] ,
    \regfile_out[59] ,
    \regfile_out[58] ,
    \regfile_out[57] ,
    \regfile_out[56] ,
    \regfile_out[55] ,
    \regfile_out[54] ,
    \regfile_out[53] ,
    \regfile_out[52] ,
    \regfile_out[51] ,
    \regfile_out[50] ,
    \regfile_out[49] ,
    \regfile_out[48] ,
    \regfile_out[47] ,
    \regfile_out[46] ,
    \regfile_out[45] ,
    \regfile_out[44] ,
    \regfile_out[43] ,
    \regfile_out[42] ,
    \regfile_out[41] ,
    \regfile_out[40] ,
    \regfile_out[39] ,
    \regfile_out[38] ,
    \regfile_out[37] ,
    \regfile_out[36] ,
    \regfile_out[35] ,
    \regfile_out[34] ,
    \regfile_out[33] ,
    \regfile_out[32] ,
    \regfile_out[31] ,
    \regfile_out[30] ,
    \regfile_out[29] ,
    \regfile_out[28] ,
    \regfile_out[27] ,
    \regfile_out[26] ,
    \regfile_out[25] ,
    \regfile_out[24] ,
    \regfile_out[23] ,
    \regfile_out[22] ,
    \regfile_out[21] ,
    \regfile_out[20] ,
    \regfile_out[19] ,
    \regfile_out[18] ,
    \regfile_out[17] ,
    \regfile_out[16] ,
    \regfile_out[15] ,
    \regfile_out[14] ,
    \regfile_out[13] ,
    \regfile_out[12] ,
    \regfile_out[11] ,
    \regfile_out[10] ,
    \regfile_out[9] ,
    \regfile_out[8] ,
    \regfile_out[7] ,
    \regfile_out[6] ,
    \regfile_out[5] ,
    \regfile_out[4] ,
    \regfile_out[3] ,
    \regfile_out[2] ,
    \regfile_out[1] ,
    \regfile_out[0] }));
 top_controller u_top_controller (.vccd1(vccd1),
    .vssd1(vssd1),
    .alu_in({\alu_in[65] ,
    \alu_in[64] ,
    \alu_in[63] ,
    \alu_in[62] ,
    \alu_in[61] ,
    \alu_in[60] ,
    \alu_in[59] ,
    \alu_in[58] ,
    \alu_in[57] ,
    \alu_in[56] ,
    \alu_in[55] ,
    \alu_in[54] ,
    \alu_in[53] ,
    \alu_in[52] ,
    \alu_in[51] ,
    \alu_in[50] ,
    \alu_in[49] ,
    \alu_in[48] ,
    \alu_in[47] ,
    \alu_in[46] ,
    \alu_in[45] ,
    \alu_in[44] ,
    \alu_in[43] ,
    \alu_in[42] ,
    \alu_in[41] ,
    \alu_in[40] ,
    \alu_in[39] ,
    \alu_in[38] ,
    \alu_in[37] ,
    \alu_in[36] ,
    \alu_in[35] ,
    \alu_in[34] ,
    \alu_in[33] ,
    \alu_in[32] ,
    \alu_in[31] ,
    \alu_in[30] ,
    \alu_in[29] ,
    \alu_in[28] ,
    \alu_in[27] ,
    \alu_in[26] ,
    \alu_in[25] ,
    \alu_in[24] ,
    \alu_in[23] ,
    \alu_in[22] ,
    \alu_in[21] ,
    \alu_in[20] ,
    \alu_in[19] ,
    \alu_in[18] ,
    \alu_in[17] ,
    \alu_in[16] ,
    \alu_in[15] ,
    \alu_in[14] ,
    \alu_in[13] ,
    \alu_in[12] ,
    \alu_in[11] ,
    \alu_in[10] ,
    \alu_in[9] ,
    \alu_in[8] ,
    \alu_in[7] ,
    \alu_in[6] ,
    \alu_in[5] ,
    \alu_in[4] ,
    \alu_in[3] ,
    \alu_in[2] ,
    \alu_in[1] ,
    \alu_in[0] }),
    .alu_out({\alu_out[35] ,
    \alu_out[34] ,
    \alu_out[33] ,
    \alu_out[32] ,
    \alu_out[31] ,
    \alu_out[30] ,
    \alu_out[29] ,
    \alu_out[28] ,
    \alu_out[27] ,
    \alu_out[26] ,
    \alu_out[25] ,
    \alu_out[24] ,
    \alu_out[23] ,
    \alu_out[22] ,
    \alu_out[21] ,
    \alu_out[20] ,
    \alu_out[19] ,
    \alu_out[18] ,
    \alu_out[17] ,
    \alu_out[16] ,
    \alu_out[15] ,
    \alu_out[14] ,
    \alu_out[13] ,
    \alu_out[12] ,
    \alu_out[11] ,
    \alu_out[10] ,
    \alu_out[9] ,
    \alu_out[8] ,
    \alu_out[7] ,
    \alu_out[6] ,
    \alu_out[5] ,
    \alu_out[4] ,
    \alu_out[3] ,
    \alu_out[2] ,
    \alu_out[1] ,
    \alu_out[0] }),
    .dffram_in({\dffram_in[63] ,
    \dffram_in[62] ,
    \dffram_in[61] ,
    \dffram_in[60] ,
    \dffram_in[59] ,
    \dffram_in[58] ,
    \dffram_in[57] ,
    \dffram_in[56] ,
    \dffram_in[55] ,
    \dffram_in[54] ,
    \dffram_in[53] ,
    \dffram_in[52] ,
    \dffram_in[51] ,
    \dffram_in[50] ,
    \dffram_in[49] ,
    \dffram_in[48] ,
    \dffram_in[47] ,
    \dffram_in[46] ,
    \dffram_in[45] ,
    \dffram_in[44] ,
    \dffram_in[43] ,
    \dffram_in[42] ,
    \dffram_in[41] ,
    \dffram_in[40] ,
    \dffram_in[39] ,
    \dffram_in[38] ,
    \dffram_in[37] ,
    \dffram_in[36] ,
    \dffram_in[35] ,
    \dffram_in[34] ,
    \dffram_in[33] ,
    \dffram_in[32] ,
    \dffram_in[31] ,
    \dffram_in[30] ,
    \dffram_in[29] ,
    \dffram_in[28] ,
    \dffram_in[27] ,
    \dffram_in[26] ,
    \dffram_in[25] ,
    \dffram_in[24] ,
    \dffram_in[23] ,
    \dffram_in[22] ,
    \dffram_in[21] ,
    \dffram_in[20] ,
    \dffram_in[19] ,
    \dffram_in[18] ,
    \dffram_in[17] ,
    \dffram_in[16] ,
    \dffram_in[15] ,
    \dffram_in[14] ,
    \dffram_in[13] ,
    \dffram_in[12] ,
    \dffram_in[11] ,
    \dffram_in[10] ,
    \dffram_in[9] ,
    \dffram_in[8] ,
    \dffram_in[7] ,
    \dffram_in[6] ,
    \dffram_in[5] ,
    \dffram_in[4] ,
    \dffram_in[3] ,
    \dffram_in[2] ,
    \dffram_in[1] ,
    \dffram_in[0] }),
    .dffram_out({\dffram_out[31] ,
    \dffram_out[30] ,
    \dffram_out[29] ,
    \dffram_out[28] ,
    \dffram_out[27] ,
    \dffram_out[26] ,
    \dffram_out[25] ,
    \dffram_out[24] ,
    \dffram_out[23] ,
    \dffram_out[22] ,
    \dffram_out[21] ,
    \dffram_out[20] ,
    \dffram_out[19] ,
    \dffram_out[18] ,
    \dffram_out[17] ,
    \dffram_out[16] ,
    \dffram_out[15] ,
    \dffram_out[14] ,
    \dffram_out[13] ,
    \dffram_out[12] ,
    \dffram_out[11] ,
    \dffram_out[10] ,
    \dffram_out[9] ,
    \dffram_out[8] ,
    \dffram_out[7] ,
    \dffram_out[6] ,
    \dffram_out[5] ,
    \dffram_out[4] ,
    \dffram_out[3] ,
    \dffram_out[2] ,
    \dffram_out[1] ,
    \dffram_out[0] }),
    .ecc_in({\ecc_in[63] ,
    \ecc_in[62] ,
    \ecc_in[61] ,
    \ecc_in[60] ,
    \ecc_in[59] ,
    \ecc_in[58] ,
    \ecc_in[57] ,
    \ecc_in[56] ,
    \ecc_in[55] ,
    \ecc_in[54] ,
    \ecc_in[53] ,
    \ecc_in[52] ,
    \ecc_in[51] ,
    \ecc_in[50] ,
    \ecc_in[49] ,
    \ecc_in[48] ,
    \ecc_in[47] ,
    \ecc_in[46] ,
    \ecc_in[45] ,
    \ecc_in[44] ,
    \ecc_in[43] ,
    \ecc_in[42] ,
    \ecc_in[41] ,
    \ecc_in[40] ,
    \ecc_in[39] ,
    \ecc_in[38] ,
    \ecc_in[37] ,
    \ecc_in[36] ,
    \ecc_in[35] ,
    \ecc_in[34] ,
    \ecc_in[33] ,
    \ecc_in[32] ,
    \ecc_in[31] ,
    \ecc_in[30] ,
    \ecc_in[29] ,
    \ecc_in[28] ,
    \ecc_in[27] ,
    \ecc_in[26] ,
    \ecc_in[25] ,
    \ecc_in[24] ,
    \ecc_in[23] ,
    \ecc_in[22] ,
    \ecc_in[21] ,
    \ecc_in[20] ,
    \ecc_in[19] ,
    \ecc_in[18] ,
    \ecc_in[17] ,
    \ecc_in[16] ,
    \ecc_in[15] ,
    \ecc_in[14] ,
    \ecc_in[13] ,
    \ecc_in[12] ,
    \ecc_in[11] ,
    \ecc_in[10] ,
    \ecc_in[9] ,
    \ecc_in[8] ,
    \ecc_in[7] ,
    \ecc_in[6] ,
    \ecc_in[5] ,
    \ecc_in[4] ,
    \ecc_in[3] ,
    \ecc_in[2] ,
    \ecc_in[1] ,
    \ecc_in[0] }),
    .ecc_out({\ecc_out[35] ,
    \ecc_out[34] ,
    \ecc_out[33] ,
    \ecc_out[32] ,
    \ecc_out[31] ,
    \ecc_out[30] ,
    \ecc_out[29] ,
    \ecc_out[28] ,
    \ecc_out[27] ,
    \ecc_out[26] ,
    \ecc_out[25] ,
    \ecc_out[24] ,
    \ecc_out[23] ,
    \ecc_out[22] ,
    \ecc_out[21] ,
    \ecc_out[20] ,
    \ecc_out[19] ,
    \ecc_out[18] ,
    \ecc_out[17] ,
    \ecc_out[16] ,
    \ecc_out[15] ,
    \ecc_out[14] ,
    \ecc_out[13] ,
    \ecc_out[12] ,
    \ecc_out[11] ,
    \ecc_out[10] ,
    \ecc_out[9] ,
    \ecc_out[8] ,
    \ecc_out[7] ,
    \ecc_out[6] ,
    \ecc_out[5] ,
    \ecc_out[4] ,
    \ecc_out[3] ,
    \ecc_out[2] ,
    \ecc_out[1] ,
    \ecc_out[0] }),
    .la_data_in({la_data_in[127],
    la_data_in[126],
    la_data_in[125],
    la_data_in[124],
    la_data_in[123],
    la_data_in[122],
    la_data_in[121],
    la_data_in[120],
    la_data_in[119],
    la_data_in[118],
    la_data_in[117],
    la_data_in[116],
    la_data_in[115],
    la_data_in[114],
    la_data_in[113],
    la_data_in[112],
    la_data_in[111],
    la_data_in[110],
    la_data_in[109],
    la_data_in[108],
    la_data_in[107],
    la_data_in[106],
    la_data_in[105],
    la_data_in[104],
    la_data_in[103],
    la_data_in[102],
    la_data_in[101],
    la_data_in[100],
    la_data_in[99],
    la_data_in[98],
    la_data_in[97],
    la_data_in[96],
    la_data_in[95],
    la_data_in[94],
    la_data_in[93],
    la_data_in[92],
    la_data_in[91],
    la_data_in[90],
    la_data_in[89],
    la_data_in[88],
    la_data_in[87],
    la_data_in[86],
    la_data_in[85],
    la_data_in[84],
    la_data_in[83],
    la_data_in[82],
    la_data_in[81],
    la_data_in[80],
    la_data_in[79],
    la_data_in[78],
    la_data_in[77],
    la_data_in[76],
    la_data_in[75],
    la_data_in[74],
    la_data_in[73],
    la_data_in[72],
    la_data_in[71],
    la_data_in[70],
    la_data_in[69],
    la_data_in[68],
    la_data_in[67],
    la_data_in[66],
    la_data_in[65],
    la_data_in[64],
    la_data_in[63],
    la_data_in[62],
    la_data_in[61],
    la_data_in[60],
    la_data_in[59],
    la_data_in[58],
    la_data_in[57],
    la_data_in[56],
    la_data_in[55],
    la_data_in[54],
    la_data_in[53],
    la_data_in[52],
    la_data_in[51],
    la_data_in[50],
    la_data_in[49],
    la_data_in[48],
    la_data_in[47],
    la_data_in[46],
    la_data_in[45],
    la_data_in[44],
    la_data_in[43],
    la_data_in[42],
    la_data_in[41],
    la_data_in[40],
    la_data_in[39],
    la_data_in[38],
    la_data_in[37],
    la_data_in[36],
    la_data_in[35],
    la_data_in[34],
    la_data_in[33],
    la_data_in[32],
    la_data_in[31],
    la_data_in[30],
    la_data_in[29],
    la_data_in[28],
    la_data_in[27],
    la_data_in[26],
    la_data_in[25],
    la_data_in[24],
    la_data_in[23],
    la_data_in[22],
    la_data_in[21],
    la_data_in[20],
    la_data_in[19],
    la_data_in[18],
    la_data_in[17],
    la_data_in[16],
    la_data_in[15],
    la_data_in[14],
    la_data_in[13],
    la_data_in[12],
    la_data_in[11],
    la_data_in[10],
    la_data_in[9],
    la_data_in[8],
    la_data_in[7],
    la_data_in[6],
    la_data_in[5],
    la_data_in[4],
    la_data_in[3],
    la_data_in[2],
    la_data_in[1],
    la_data_in[0]}),
    .la_data_out({la_data_out[127],
    la_data_out[126],
    la_data_out[125],
    la_data_out[124],
    la_data_out[123],
    la_data_out[122],
    la_data_out[121],
    la_data_out[120],
    la_data_out[119],
    la_data_out[118],
    la_data_out[117],
    la_data_out[116],
    la_data_out[115],
    la_data_out[114],
    la_data_out[113],
    la_data_out[112],
    la_data_out[111],
    la_data_out[110],
    la_data_out[109],
    la_data_out[108],
    la_data_out[107],
    la_data_out[106],
    la_data_out[105],
    la_data_out[104],
    la_data_out[103],
    la_data_out[102],
    la_data_out[101],
    la_data_out[100],
    la_data_out[99],
    la_data_out[98],
    la_data_out[97],
    la_data_out[96],
    la_data_out[95],
    la_data_out[94],
    la_data_out[93],
    la_data_out[92],
    la_data_out[91],
    la_data_out[90],
    la_data_out[89],
    la_data_out[88],
    la_data_out[87],
    la_data_out[86],
    la_data_out[85],
    la_data_out[84],
    la_data_out[83],
    la_data_out[82],
    la_data_out[81],
    la_data_out[80],
    la_data_out[79],
    la_data_out[78],
    la_data_out[77],
    la_data_out[76],
    la_data_out[75],
    la_data_out[74],
    la_data_out[73],
    la_data_out[72],
    la_data_out[71],
    la_data_out[70],
    la_data_out[69],
    la_data_out[68],
    la_data_out[67],
    la_data_out[66],
    la_data_out[65],
    la_data_out[64],
    la_data_out[63],
    la_data_out[62],
    la_data_out[61],
    la_data_out[60],
    la_data_out[59],
    la_data_out[58],
    la_data_out[57],
    la_data_out[56],
    la_data_out[55],
    la_data_out[54],
    la_data_out[53],
    la_data_out[52],
    la_data_out[51],
    la_data_out[50],
    la_data_out[49],
    la_data_out[48],
    la_data_out[47],
    la_data_out[46],
    la_data_out[45],
    la_data_out[44],
    la_data_out[43],
    la_data_out[42],
    la_data_out[41],
    la_data_out[40],
    la_data_out[39],
    la_data_out[38],
    la_data_out[37],
    la_data_out[36],
    la_data_out[35],
    la_data_out[34],
    la_data_out[33],
    la_data_out[32],
    la_data_out[31],
    la_data_out[30],
    la_data_out[29],
    la_data_out[28],
    la_data_out[27],
    la_data_out[26],
    la_data_out[25],
    la_data_out[24],
    la_data_out[23],
    la_data_out[22],
    la_data_out[21],
    la_data_out[20],
    la_data_out[19],
    la_data_out[18],
    la_data_out[17],
    la_data_out[16],
    la_data_out[15],
    la_data_out[14],
    la_data_out[13],
    la_data_out[12],
    la_data_out[11],
    la_data_out[10],
    la_data_out[9],
    la_data_out[8],
    la_data_out[7],
    la_data_out[6],
    la_data_out[5],
    la_data_out[4],
    la_data_out[3],
    la_data_out[2],
    la_data_out[1],
    la_data_out[0]}),
    .regfile_in({\regfile_in[76] ,
    \regfile_in[75] ,
    \regfile_in[74] ,
    \regfile_in[73] ,
    \regfile_in[72] ,
    \regfile_in[71] ,
    \regfile_in[70] ,
    \regfile_in[69] ,
    \regfile_in[68] ,
    \regfile_in[67] ,
    \regfile_in[66] ,
    \regfile_in[65] ,
    \regfile_in[64] ,
    \regfile_in[63] ,
    \regfile_in[62] ,
    \regfile_in[61] ,
    \regfile_in[60] ,
    \regfile_in[59] ,
    \regfile_in[58] ,
    \regfile_in[57] ,
    \regfile_in[56] ,
    \regfile_in[55] ,
    \regfile_in[54] ,
    \regfile_in[53] ,
    \regfile_in[52] ,
    \regfile_in[51] ,
    \regfile_in[50] ,
    \regfile_in[49] ,
    \regfile_in[48] ,
    \regfile_in[47] ,
    \regfile_in[46] ,
    \regfile_in[45] ,
    \regfile_in[44] ,
    \regfile_in[43] ,
    \regfile_in[42] ,
    \regfile_in[41] ,
    \regfile_in[40] ,
    \regfile_in[39] ,
    \regfile_in[38] ,
    \regfile_in[37] ,
    \regfile_in[36] ,
    \regfile_in[35] ,
    \regfile_in[34] ,
    \regfile_in[33] ,
    \regfile_in[32] ,
    \regfile_in[31] ,
    \regfile_in[30] ,
    \regfile_in[29] ,
    \regfile_in[28] ,
    \regfile_in[27] ,
    \regfile_in[26] ,
    \regfile_in[25] ,
    \regfile_in[24] ,
    \regfile_in[23] ,
    \regfile_in[22] ,
    \regfile_in[21] ,
    \regfile_in[20] ,
    \regfile_in[19] ,
    \regfile_in[18] ,
    \regfile_in[17] ,
    \regfile_in[16] ,
    \regfile_in[15] ,
    \regfile_in[14] ,
    \regfile_in[13] ,
    \regfile_in[12] ,
    \regfile_in[11] ,
    \regfile_in[10] ,
    \regfile_in[9] ,
    \regfile_in[8] ,
    \regfile_in[7] ,
    \regfile_in[6] ,
    \regfile_in[5] ,
    \regfile_in[4] ,
    \regfile_in[3] ,
    \regfile_in[2] ,
    \regfile_in[1] ,
    \regfile_in[0] }),
    .regfile_out({\regfile_out[63] ,
    \regfile_out[62] ,
    \regfile_out[61] ,
    \regfile_out[60] ,
    \regfile_out[59] ,
    \regfile_out[58] ,
    \regfile_out[57] ,
    \regfile_out[56] ,
    \regfile_out[55] ,
    \regfile_out[54] ,
    \regfile_out[53] ,
    \regfile_out[52] ,
    \regfile_out[51] ,
    \regfile_out[50] ,
    \regfile_out[49] ,
    \regfile_out[48] ,
    \regfile_out[47] ,
    \regfile_out[46] ,
    \regfile_out[45] ,
    \regfile_out[44] ,
    \regfile_out[43] ,
    \regfile_out[42] ,
    \regfile_out[41] ,
    \regfile_out[40] ,
    \regfile_out[39] ,
    \regfile_out[38] ,
    \regfile_out[37] ,
    \regfile_out[36] ,
    \regfile_out[35] ,
    \regfile_out[34] ,
    \regfile_out[33] ,
    \regfile_out[32] ,
    \regfile_out[31] ,
    \regfile_out[30] ,
    \regfile_out[29] ,
    \regfile_out[28] ,
    \regfile_out[27] ,
    \regfile_out[26] ,
    \regfile_out[25] ,
    \regfile_out[24] ,
    \regfile_out[23] ,
    \regfile_out[22] ,
    \regfile_out[21] ,
    \regfile_out[20] ,
    \regfile_out[19] ,
    \regfile_out[18] ,
    \regfile_out[17] ,
    \regfile_out[16] ,
    \regfile_out[15] ,
    \regfile_out[14] ,
    \regfile_out[13] ,
    \regfile_out[12] ,
    \regfile_out[11] ,
    \regfile_out[10] ,
    \regfile_out[9] ,
    \regfile_out[8] ,
    \regfile_out[7] ,
    \regfile_out[6] ,
    \regfile_out[5] ,
    \regfile_out[4] ,
    \regfile_out[3] ,
    \regfile_out[2] ,
    \regfile_out[1] ,
    \regfile_out[0] }));
endmodule

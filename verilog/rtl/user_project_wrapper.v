// SPDX-FileCopyrightText: 2020 Efabless Corporation
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
// SPDX-License-Identifier: Apache-2.0

`default_nettype none
/*
 *-------------------------------------------------------------
 *
 * user_project_wrapper
 *
 * This wrapper enumerates all of the pins available to the
 * user for the user project.
 *
 * An example user project is provided in this wrapper.  The
 * example should be removed and replaced with the actual
 * user project.
 *
 *-------------------------------------------------------------
 */

module user_project_wrapper #(
    parameter BITS = 32
) (
`ifdef USE_POWER_PINS
    inout vdda1,	// User area 1 3.3V supply
    inout vdda2,	// User area 2 3.3V supply
    inout vssa1,	// User area 1 analog ground
    inout vssa2,	// User area 2 analog ground
    inout vccd1,	// User area 1 1.8V supply
    inout vccd2,	// User area 2 1.8v supply
    inout vssd1,	// User area 1 digital ground
    inout vssd2,	// User area 2 digital ground
`endif

    // Wishbone Slave ports (WB MI A)
    input wb_clk_i,
    input wb_rst_i,
    input wbs_stb_i,
    input wbs_cyc_i,
    input wbs_we_i,
    input [3:0] wbs_sel_i,
    input [31:0] wbs_dat_i,
    input [31:0] wbs_adr_i,
    output wbs_ack_o,
    output [31:0] wbs_dat_o,

    // Logic Analyzer Signals
    input  [127:0] la_data_in,
    output [127:0] la_data_out,
    input  [127:0] la_oenb,

    // IOs
    input  [`MPRJ_IO_PADS-1:0] io_in,
    output [`MPRJ_IO_PADS-1:0] io_out,
    output [`MPRJ_IO_PADS-1:0] io_oeb,

    // Analog (direct connection to GPIO pad---use with caution)
    // Note that analog I/O is not available on the 7 lowest-numbered
    // GPIO pads, and so the analog_io indexing is offset from the
    // GPIO indexing by 7 (also upper 2 GPIOs do not have analog_io).
    inout [`MPRJ_IO_PADS-10:0] analog_io,

    // Independent clock (on independent integer divider)
    input   user_clock2,

    // User maskable interrupt signals
    output [2:0] user_irq
);

/*--------------------------------------*/
/* User project is instantiated here    */
/*--------------------------------------*/

// ------------------------------------------------------------
// Top controller interconnect
// ------------------------------------------------------------

wire [63:0] dffram_in;
wire [65:0] alu_in;
wire [76:0] regfile_in;
wire [63:0] ecc_in;

wire [31:0] dffram_out;
wire [35:0] alu_out;
wire [63:0] regfile_out;
wire [35:0] ecc_out;

top_controller u_top_controller (
    .la_data_in(la_data_in),
    .la_data_out(la_data_out),

    .dffram_in(dffram_in),
    .alu_in(alu_in),
    .regfile_in(regfile_in),
    .ecc_in(ecc_in),

    .dffram_out(dffram_out),
    .alu_out(alu_out),
    .regfile_out(regfile_out),
    .ecc_out(ecc_out),

    .wbs_ack_o(wbs_ack_o),
    .wbs_dat_o(wbs_dat_o),
    .io_out(io_out),
    .io_oeb(io_oeb),
    .user_irq(user_irq)
);


// ------------------------------------------------------------
// Regular DFFRAM project: controller + RAM macro
// ------------------------------------------------------------

wire        dffram_ram_en;
wire [3:0]  dffram_ram_we;
wire [8:0]  dffram_ram_addr;
wire [31:0] dffram_ram_din;
wire [31:0] dffram_ram_dout;

dffram_project u_dffram_ctrl (
`ifdef USE_POWER_PINS
    .vccd1(vccd1),
    .vssd1(vssd1),
`endif
    .la_data_in(dffram_in),
    .la_data_out(dffram_out),

    .ram_en(dffram_ram_en),
    .ram_we(dffram_ram_we),
    .ram_addr(dffram_ram_addr),
    .ram_din(dffram_ram_din),
    .ram_dout(dffram_ram_dout)
);

DFFRAM512x32 u_dffram_ram (
    .CLK(wb_clk_i),
`ifdef USE_POWER_PINS
    .VGND(vssd1),
    .VPWR(vccd1),
`endif
    .EN0(dffram_ram_en),
    .A0(dffram_ram_addr),
    .Di0(dffram_ram_din),
    .Do0(dffram_ram_dout),
    .WE0(dffram_ram_we)
);

// ------------------------------------------------------------
// ALU macro
// ------------------------------------------------------------


alu_wrapper u_alu (
`ifdef USE_POWER_PINS
    .vccd1(vccd1),
    .vssd1(vssd1),
`endif
    .macro_in(alu_in),
    .macro_out(alu_out)
);

// ------------------------------------------------------------
// Register file macro
// ------------------------------------------------------------


regfile_wrapper u_regfile (
`ifdef USE_POWER_PINS
    .vccd1(vccd1),
    .vssd1(vssd1),
`endif
    .clk(wb_clk_i),
    .macro_in(regfile_in),
    .macro_out(regfile_out)
);

// ------------------------------------------------------------
// ECC DFFRAM project: controller + RAM macro
// ------------------------------------------------------------

wire        ecc_ram_en;
wire [3:0]  ecc_ram_we;
wire [8:0]  ecc_ram_addr;
wire [31:0] ecc_ram_din;
wire [31:0] ecc_ram_dout;

dffram_project_ecc u_ecc_dffram_ctrl (
`ifdef USE_POWER_PINS
    .vccd1(vccd1),
    .vssd1(vssd1),
`endif
    .clk(wb_clk_i),

    .la_data_in(ecc_in),
    .la_data_out(ecc_out),

    .ram_en(ecc_ram_en),
    .ram_we(ecc_ram_we),
    .ram_addr(ecc_ram_addr),
    .ram_din(ecc_ram_din),
    .ram_dout(ecc_ram_dout)
);

DFFRAM512x32 u_ecc_dffram_ram (
    .CLK(wb_clk_i),
`ifdef USE_POWER_PINS
    .VGND(vssd1),
    .VPWR(vccd1),
`endif
    .EN0(ecc_ram_en),
    .A0(ecc_ram_addr),
    .Di0(ecc_ram_din),
    .Do0(ecc_ram_dout),
    .WE0(ecc_ram_we)
);

endmodule	// user_project_wrapper

`default_nettype wire

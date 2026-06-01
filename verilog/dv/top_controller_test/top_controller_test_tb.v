`timescale 1ns/1ps
`default_nettype none

module top_controller_test_tb;

reg  [127:0] la_data_in;
wire [127:0] la_data_out;

wire [63:0] dffram_in;
wire [65:0] alu_in;
wire [76:0] regfile_in;
wire [63:0] ecc_in;

reg [31:0] dffram_out;
reg [35:0] alu_out;
reg [63:0] regfile_out;
reg [35:0] ecc_out;

top_controller dut (
    .la_data_in(la_data_in),
    .la_data_out(la_data_out),
    .dffram_in(dffram_in),
    .alu_in(alu_in),
    .regfile_in(regfile_in),
    .ecc_in(ecc_in),
    .dffram_out(dffram_out),
    .alu_out(alu_out),
    .regfile_out(regfile_out),
    .ecc_out(ecc_out)
);

task check;
    input [1:0] sel;
    input [76:0] payload;
    begin
        la_data_in = 128'b0;
        la_data_in[1:0]  = sel;
        la_data_in[78:2] = payload;

        dffram_out  = 32'hDEADBEEF;
        alu_out     = 36'hA_12345678;
        regfile_out = 64'h11223344_55667788;
        ecc_out     = 36'hB_CAFEBABE;

        #1;

        case (sel)
            2'b00: begin
                if (dffram_in !== payload[63:0]) $fatal(1,"DFFRAM input failed");
                if (alu_in !== 66'b0) $fatal(1,"ALU should be isolated");
                if (la_data_out[63:0] !== {32'b0, dffram_out}) $fatal(1,"DFFRAM output failed");
            end

            2'b01: begin
                if (alu_in !== payload[65:0]) $fatal(1,"ALU input failed");
                if (dffram_in !== 64'b0) $fatal(1,"DFFRAM should be isolated");
                if (la_data_out[63:0] !== {28'b0, alu_out}) $fatal(1,"ALU output failed");
            end

            2'b10: begin
                if (regfile_in !== payload) $fatal(1,"Regfile input failed");
                if (ecc_in !== 64'b0) $fatal(1,"ECC should be isolated");
                if (la_data_out[63:0] !== regfile_out) $fatal(1,"Regfile output failed");
            end

            2'b11: begin
                if (ecc_in !== payload[63:0]) $fatal(1,"ECC input failed");
                if (regfile_in !== 77'b0) $fatal(1,"Regfile should be isolated");
                if (la_data_out[63:0] !== {28'b0, ecc_out}) $fatal(1,"ECC output failed");
            end
        endcase

        if (la_data_out[65:64] !== sel) $fatal(1,"design_sel echo failed");
        if (la_data_out[127:66] !== 62'b0) $fatal(1,"upper LA output not zero");

        $display("PASS sel=%b", sel);
    end
endtask

initial begin
check(2'b00, 77'h00000000012345678);
check(2'b01, 77'h000000003AAAABBBB);
check(2'b10, 77'h1123456789ABCDEF0);
check(2'b11, 77'h000000000CAFEBABE);

    $display("TOP_CONTROLLER TEST PASS");
    $finish;
end

endmodule

`default_nettype wire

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

    wire [8:0]  addr;
    wire [3:0]  we;
    wire        en;
    wire        ecc_enable;
    wire [31:0] write_data;

    wire [38:0] code_write;
    wire [38:0] code_read;
    wire [31:0] corrected_data;
    wire        single_error;
    wire        double_error;
    wire        parity_error;
    wire [5:0]  syndrome;

    reg [6:0] ecc_mem [0:511];

    assign addr       = la_data_in[8:0];
    assign we         = la_data_in[12:9];
    assign en         = la_data_in[13];
    assign ecc_enable = la_data_in[14];
    assign write_data = la_data_in[63:32];

    assign ram_addr = addr;
    assign ram_we   = we;
    assign ram_en   = en;
    assign ram_din  = write_data;

    hamming32_secded_encode_classic enc (
        .data_in(write_data),
        .code_out(code_write)
    );

    always @(posedge clk) begin
        if (en && (we == 4'b1111) && ecc_enable) begin
            ecc_mem[addr] <= {
                code_write[38], // overall parity
                code_write[31], // parity position 32
                code_write[15], // parity position 16
                code_write[7],  // parity position 8
                code_write[3],  // parity position 4
                code_write[1],  // parity position 2
                code_write[0]   // parity position 1
            };
        end
    end

    assign code_read = insert_ecc_bits(ram_dout, ecc_mem[addr]);

    hamming32_secded_decode_classic dec (
        .code_in(code_read),
        .data_out(corrected_data),
        .code_corrected(),
        .single_error(single_error),
        .double_error(double_error),
        .overall_parity_error(parity_error),
        .syndrome(syndrome)
    );

    assign la_data_out[31:0] = ecc_enable ? corrected_data : ram_dout;
    assign la_data_out[32]   = ecc_enable ? single_error   : 1'b0;
    assign la_data_out[33]   = ecc_enable ? double_error   : 1'b0;
    assign la_data_out[34]   = ecc_enable ? parity_error   : 1'b0;
    assign la_data_out[35]   = ecc_enable;

    function [38:0] insert_ecc_bits;
        input [31:0] data;
        input [6:0]  ecc;

        integer pos;
        integer d;
        reg [38:0] code;

        begin
            code = 39'b0;
            d = 0;

            for (pos = 1; pos <= 38; pos = pos + 1) begin
                if (!(pos == 1 || pos == 2 || pos == 4 ||
                      pos == 8 || pos == 16 || pos == 32)) begin
                    code[pos-1] = data[d];
                    d = d + 1;
                end
            end

            code[0]  = ecc[0]; // position 1
            code[1]  = ecc[1]; // position 2
            code[3]  = ecc[2]; // position 4
            code[7]  = ecc[3]; // position 8
            code[15] = ecc[4]; // position 16
            code[31] = ecc[5]; // position 32
            code[38] = ecc[6]; // overall parity

            insert_ecc_bits = code;
        end
    endfunction

endmodule


module hamming32_secded_encode_classic (
    input  wire [31:0] data_in,
    output wire [38:0] code_out
);

    reg [38:0] code;

    integer pos;
    integer d;
    integer p;

    always @(*) begin
        code = 39'b0;
        d = 0;

        // Insert data bits into non-parity positions
        for (pos = 1; pos <= 38; pos = pos + 1) begin
            if (!(pos == 1  ||
                  pos == 2  ||
                  pos == 4  ||
                  pos == 8  ||
                  pos == 16 ||
                  pos == 32)) begin

                code[pos-1] = data_in[d];
                d = d + 1;
            end
        end

        // Compute parity bits
        for (p = 1; p <= 32; p = p << 1) begin
            code[p-1] = 1'b0;

            for (pos = 1; pos <= 38; pos = pos + 1) begin
                if ((pos & p) != 0)
                    code[p-1] = code[p-1] ^ code[pos-1];
            end
        end

        // Overall parity bit at position 39
        code[38] = ^code[37:0];
    end

    assign code_out = code;

endmodule



module hamming32_secded_decode_classic (
    input  wire [38:0] code_in,

    output reg  [31:0] data_out,
    output reg  [38:0] code_corrected,

    output wire        single_error,
    output wire        double_error,
    output wire        overall_parity_error,

    output reg  [5:0] syndrome
);

    integer pos;
    integer d;
    integer p;

    reg [38:0] corrected;

    reg parity_calc;

    wire overall_check;

    assign overall_check = ^code_in;

    assign single_error =
        overall_check && (syndrome != 6'b0);

    assign overall_parity_error =
        overall_check && (syndrome == 6'b0);

    assign double_error =
        (~overall_check) && (syndrome != 6'b0);

    always @(*) begin

        syndrome = 6'b0;

        // Recompute syndrome bits
        for (p = 1; p <= 32; p = p << 1) begin

            parity_calc = 1'b0;

            for (pos = 1; pos <= 38; pos = pos + 1) begin
                if ((pos & p) != 0)
                    parity_calc = parity_calc ^ code_in[pos-1];
            end

            case (p)
                1:  syndrome[0] = parity_calc;
                2:  syndrome[1] = parity_calc;
                4:  syndrome[2] = parity_calc;
                8:  syndrome[3] = parity_calc;
                16: syndrome[4] = parity_calc;
                32: syndrome[5] = parity_calc;
            endcase
        end

        corrected = code_in;

        // Correct single-bit error
        if (single_error && (syndrome <= 6'd38))
            corrected[syndrome-1] =
                ~code_in[syndrome-1];

        // Correct overall parity bit error
        if (overall_parity_error)
            corrected[38] = ~code_in[38];

        code_corrected = corrected;

        // Extract corrected data bits
        data_out = 32'b0;
        d = 0;

        for (pos = 1; pos <= 38; pos = pos + 1) begin

            if (!(pos == 1  ||
                  pos == 2  ||
                  pos == 4  ||
                  pos == 8  ||
                  pos == 16 ||
                  pos == 32)) begin

                data_out[d] = corrected[pos-1];
                d = d + 1;
            end
        end
    end

endmodule

`default_nettype wire

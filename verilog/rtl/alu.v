`default_nettype none

module alu (
    input  wire [31:0] a,
    input  wire [31:0] b,
    input  wire [1:0]  ALUControl,
    output reg  [31:0] Result,
    output wire [3:0]  ALUFlags
);

    wire neg, zero, carry, overflow;
    wire [31:0] condinvb;
    wire [32:0] sum;

    assign condinvb = ALUControl[0] ? ~b : b;
    assign sum = {1'b0, a} + {1'b0, condinvb} + ALUControl[0];

    always @(*) begin
        casez (ALUControl[1:0])
            2'b0?: Result = sum[31:0];
            2'b10: Result = a & b;
            2'b11: Result = a | b;
            default: Result = 32'b0;
        endcase
    end

    assign neg = Result[31];
    assign zero = (Result == 32'b0);
    assign carry = (ALUControl[1] == 1'b0) & sum[32];
    assign overflow = (ALUControl[1] == 1'b0) &
                      ~(a[31] ^ b[31] ^ ALUControl[0]) &
                      (a[31] ^ sum[31]);

    assign ALUFlags = {neg, zero, carry, overflow};

endmodule

`default_nettype wire

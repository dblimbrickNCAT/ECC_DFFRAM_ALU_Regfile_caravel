`default_nettype none

module regfile (
    input  wire        clk,
    input  wire        we3,
    input  wire [3:0]  ra1,
    input  wire [3:0]  ra2,
    input  wire [3:0]  wa3,
    input  wire [31:0] wd3,
    input  wire [31:0] r15,
    output wire [31:0] rd1,
    output wire [31:0] rd2
);

    reg [31:0] rf [14:0];

    always @(posedge clk) begin
        if (we3 && wa3 != 4'd15)
            rf[wa3] <= wd3;
    end

    assign rd1 = (ra1 == 4'd15) ? r15 : rf[ra1];
    assign rd2 = (ra2 == 4'd15) ? r15 : rf[ra2];

endmodule

`default_nettype wire

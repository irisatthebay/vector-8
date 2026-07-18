module alu_8bit (
    input  [7:0] a_reg,
    input  [7:0] data_in,
    input  [4:0] opcode,
    output reg [7:0] out,
    output wire zero
);
// 	wire [7:0] mac_product = (data_in * 8'd3) & 8'hFF;
// 	wire [7:0] mac_sum     = a_reg + mac_product;
// 
//     always @(*) begin
//         case (opcode)
//             5'h01: out = data_in;
//             5'h02: out = a_reg + data_in;
//             5'h03: out = a_reg - data_in;
//             5'h04: out = a_reg & data_in;
//             5'h05: out = a_reg | data_in;
//             5'h06: out = a_reg ^ data_in;
//             5'h07: out = a_reg << 1;
//             5'h08: out = a_reg >> 1;
//             5'h09: out = {a_reg[6:0], a_reg[7]};
//             5'h0A: out = {a_reg[0], a_reg[7:1]};
//             5'h0B: out = a_reg + 1'b1;
//             //5'h0C: out = a_reg - 1'b1;
//             5'h0C:   // MAC_REV — use the pre-declared wires
//             		out = {mac_sum[0], mac_sum[1], mac_sum[2], mac_sum[3],
//                    mac_sum[4], mac_sum[5], mac_sum[6], mac_sum[7]} ^ 8'hA5;
//             default: out = a_reg;
//         endcase
//     end
// Declare OUTSIDE the always block
wire [15:0] mac_product_full = {8'b0, data_in} * 16'd3;  // 16-bit multiply, no overflow
wire  [7:0] mac_product      = mac_product_full[7:0];     // truncate to 8-bit (& 0xFF)
wire  [7:0] mac_sum          = a_reg + mac_product;       // 8-bit add, natural wrap

always @(*) begin
    case (opcode)
        5'h01: out = data_in;
        5'h02: out = a_reg + data_in;
        5'h03: out = a_reg - data_in;
        5'h04: out = a_reg & data_in;
        5'h05: out = a_reg | data_in;
        5'h06: out = a_reg ^ data_in;
        5'h07: out = a_reg << 1;
        5'h08: out = a_reg >> 1;
        5'h09: out = {a_reg[6:0], a_reg[7]};  // ROL
        5'h0A: out = {a_reg[0], a_reg[7:1]};  // ROR
        5'h0B: out = a_reg + 1'b1;             // INC
        5'h0C: out = {                          // MAC_REV
                    mac_sum[0], mac_sum[1], mac_sum[2], mac_sum[3],
                    mac_sum[4], mac_sum[5], mac_sum[6], mac_sum[7]
                } ^ 8'hA5;
        default: out = a_reg;
    endcase
end
    assign zero = (out == 8'b0);
endmodule
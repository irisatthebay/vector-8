module cpu_core (
    input  clk,
    input  rst_n,
    input  i_step,
    input  [4:0] opcode,
    input  [7:0] data_in,
    output reg [7:0] pc,
    output reg [7:0] acc
);
    wire [7:0] alu_out, product, summed, rev;
    wire alu_zero;
    reg  z_flag;

    alu_8bit u_alu (
        .a_reg(acc),
        .data_in(data_in),
        .opcode(opcode),
        .out(alu_out),
        .zero(alu_zero)
    );

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pc     <= 8'h00;
            acc    <= 8'h00;
            z_flag <= 1'b0;
        end else if (i_step) begin
            // Default: Increment PC
            pc <= pc + 1'b1;

            case (opcode)
                // Logical/Arithmetic Group
                5'h01, 5'h02, 5'h03, 5'h04, 5'h05, 5'h06, 
                5'h07, 5'h08, 5'h09, 5'h0A, 5'h0B, 5'h0C: begin
                    acc    <= alu_out;
                    z_flag <= alu_zero;
                end
                
                // Branching Group
                5'h0D: pc <= data_in;             // JMP
                5'h0E: if (z_flag) pc <= data_in; // JZ
                5'h0F: if (!z_flag) pc <= data_in;// JNZ
                // 5'h10: begin   // OP_MAC_REV
// 		        // Step 1: multiply input by constant (8-bit truncated)
//         			wire [7:0] product = (data_in * 8'd3) & 8'hFF;
//         			// Step 2: accumulate
//         			wire [7:0] summed  = acc + product;
//         			// Step 3: bit-reverse
//        			wire [7:0] rev = {summed[0], summed[1], summed[2], summed[3],
//                 			          summed[4], summed[5], summed[6], summed[7]};
//        			// Step 4: XOR salt
//         			acc    <= rev ^ 8'hA5;
//         			z_flag <= (rev ^ 8'hA5) == 8'h00;
//     				end
                
                default: ; // NOP
            endcase
        end
    end
endmodule
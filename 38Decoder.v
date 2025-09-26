// Filename: 38Decoder.v
// 74LS138 3-to-8 Line Decoder/Demultiplexer Behavioral Model

module 38Decoder (
    input   wire        G1,    // Enable 1 (Active High)
    input   wire        nG2A,  // Enable 2 (Active Low)
    input   wire        nG2B,  // Enable 3 (Active Low)
    input   wire        A,     // Address bit 0 (LSB)
    input   wire        B,     // Address bit 1
    input   wire        C,     // Address bit 2 (MSB)
    output  reg [7:0]   Y_n // Outputs (Active Low)
);

    // Internal enable signal
    wire enable;
    assign enable = G1 & ~nG2A & ~nG2B;

    always @(*) begin
        if (enable) begin
            // When enabled, decode the inputs
            case ({C, B, A})
									3'b000: Y_n = 8'b11111110;
									3'b001: Y_n = 8'b11111101;
									3'b010: Y_n = 8'b11111011;
									3'b011: Y_n = 8'b11110111;
									3'b100: Y_n = 8'b11101111;
									3'b101: Y_n = 8'b11011111;
									3'b110: Y_n = 8'b10111111;
									3'b111: Y_n = 8'b01111111;
                default:	Y_n = 8'b11111111; // Default case for safety
            endcase
        end else begin
            // When disabled, all outputs are high
            Y_n = 8'b11111111;
        end
    end

endmodule
module alu (
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire [2:0] opcode,

    output reg  [7:0] result,
    output reg        carry,
    output reg        zero,
    output reg        overflow
);

    wire SUB;
    wire [7:0] B_modified;
    wire [8:0] arithmetic_result;

    assign SUB = (opcode == 3'b001);

    assign B_modified = B ^ {8{SUB}};

    assign arithmetic_result =
        {1'b0, A} + {1'b0, B_modified} + SUB;

always @(*) begin
    case (opcode)

        3'b000: result = arithmetic_result[7:0]; // ADD
        3'b001: result = arithmetic_result[7:0]; // SUB
        3'b010: result = A & B;                  // AND
        3'b011: result = A | B;                  // OR
        3'b100: result = A ^ B;                  // XOR
        3'b101: result = ~A;                     // NOT A
        3'b110: result = A << B[2:0];            // SLL
        3'b111: result = A >> B[2:0];            // SRL

        default: result = 8'b00000000;

    endcase
end
always @(*) begin
    zero = (result == 8'b00000000);

    carry = 1'b0;
    overflow = 1'b0;

    if (opcode == 3'b000) begin
        carry = arithmetic_result[8];
        overflow = (~(A[7] ^ B[7])) & (A[7] ^ result[7]);
    end

    else if (opcode == 3'b001) begin
    carry = arithmetic_result[8];
    overflow = (A[7] ^ B[7]) & (A[7] ^ result[7]);
end

end

endmodule
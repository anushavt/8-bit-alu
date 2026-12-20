
module alu_tb;

    reg [7:0] A, B;
    reg [2:0] opcode;

    wire [7:0] result;
    wire carry, zero, overflow;

    integer errors;

    alu uut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .zero(zero),
        .overflow(overflow)
    );

    task check;
        input [7:0] expected_result;
        input expected_carry;
        input expected_zero;
        input expected_overflow;

        begin
            #10;

            if (result !== expected_result ||
                carry !== expected_carry ||
                zero !== expected_zero ||
                overflow !== expected_overflow) begin

                $display("FAIL: opcode=%b A=%d B=%d",
                         opcode, A, B);
                errors = errors + 1;

            end
            else begin
                $display("PASS: opcode=%b A=%d B=%d",
                         opcode, A, B);
            end
        end
    endtask

    initial begin
        
    errors = 0;

    $dumpfile("simulation/alu_wave.vcd");
    $dumpvars(0, alu_tb);

    // SUBTRACTION BORROW
    A = 8'd5; B = 8'd10; opcode = 3'b001;
    check(8'd251, 0, 0, 0);

    // MAXIMUM ADDITION
    A = 8'd255; B = 8'd1; opcode = 3'b000;
    check(8'd0, 1, 1, 0);

    // SUBTRACTION OVERFLOW
    A = 8'b10000000;
    B = 8'd1;
    opcode = 3'b001;
    check(8'd127, 1, 0, 1);

        // ADD
        A = 8'd10; B = 8'd5; opcode = 3'b000;
        check(8'd15, 0, 0, 0);

        // SUB
        A = 8'd10; B = 8'd5; opcode = 3'b001;
        check(8'd5, 1, 0, 0);

        // AND
        A = 8'b00001111; B = 8'b00000101; opcode = 3'b010;
        check(8'b00000101, 0, 0, 0);

        // OR
        A = 8'b00001111; B = 8'b00000101; opcode = 3'b011;
        check(8'b00001111, 0, 0, 0);

        // XOR
        A = 8'b00001111; B = 8'b00000101; opcode = 3'b100;
        check(8'b00001010, 0, 0, 0);

        // NOT A
        A = 8'b00001111; B = 8'd0; opcode = 3'b101;
        check(8'b11110000, 0, 0, 0);

        // SLL
        A = 8'b00001101; B = 8'd1; opcode = 3'b110;
        check(8'b00011010, 0, 0, 0);

        // SRL
        A = 8'b00001101; B = 8'd1; opcode = 3'b111;
        check(8'b00000110, 0, 0, 0);

        // ADD overflow
        A = 8'd127; B = 8'd1; opcode = 3'b000;
        check(8'b10000000, 0, 0, 1);

        // Zero result
        A = 8'd5; B = 8'd5; opcode = 3'b001;
        check(8'd0, 1, 1, 0);

        $display("----------------------------");
        $display("Total errors: %0d", errors);
        $display("----------------------------");

        $finish;
    end

endmodule

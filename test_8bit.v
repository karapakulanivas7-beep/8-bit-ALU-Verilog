
`timescale 1ns / 1ps
module alu_tb;
    reg [7:0] A;
    reg [7:0] B;
    reg [2:0] opcode;
    wire [7:0] result;
    wire zero;
    reg [7:0] expected_result;
    reg expected_zero;
    integer pass_count;
    integer fail_count;// Instantiate DUT
    alu uut (.A(A),.B(B),.opcode(opcode), .result(result),.zero(zero));// Task for automatic checking
    task check_result;
        input [2:0] op;
        input [7:0] expected;
        begin
            opcode = op;
            expected_result = expected;
            expected_zero = (expected == 8'd0);
            #10;
            if ((result === expected_result) &&
                (zero === expected_zero)) begin
                $display("PASS: Opcode=%b Result=%d",
                         opcode, result);
                pass_count = pass_count + 1;
            end
            else begin
                $display("FAIL: Opcode=%b Expected=%d Actual=%d",
                         opcode, expected_result, result);
                fail_count = fail_count + 1;
            end
        end
    endtask
    initial begin

        A = 8'd5;
        B = 8'd3;

        pass_count = 0;
        fail_count = 0;

        $display("Starting ALU Verification");

        check_result(3'b000, 8'd8);   // ADD
        check_result(3'b001, 8'd2);   // SUB
        check_result(3'b010, 8'd1);   // AND
        check_result(3'b011, 8'd7);   // OR
        check_result(3'b100, 8'd6);   // XOR
        check_result(3'b101, 8'd250); // NOT
        check_result(3'b110, 8'd10);  // SHL
        check_result(3'b111, 8'd2);   // SHR

        $display("--------------------------");
        $display("Total PASS = %0d", pass_count);
        $display("Total FAIL = %0d", fail_count);
        $display("--------------------------");

        if (fail_count == 0)
            $display("ALU VERIFICATION SUCCESSFUL");
        else
            $display("ALU VERIFICATION FAILED");

       
        A = 8'd5;
        B = 8'd5;
        check_result(3'b001, 8'd0); // SUB: zero flag test
         $finish;

    end

endmodule

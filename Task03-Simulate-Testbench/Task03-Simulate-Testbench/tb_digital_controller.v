`timescale 1ns/1ps

module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_data;
    reg expected;
    integer i, pass_count, fail_count;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b),
        .output_data(output_data)
    );

    initial begin
        pass_count = 0; fail_count = 0;
        $display("case  reset enable input_a input_b | expected observed result");
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            expected = (~reset) & enable & input_a & input_b;
            #10;
            if (output_data === expected) begin
                pass_count = pass_count + 1;
                $display("T%02d   %b     %b      %b       %b       | %b        %b        PASS",
                         i+1, reset, enable, input_a, input_b, expected, output_data);
            end else begin
                fail_count = fail_count + 1;
                $display("T%02d   %b     %b      %b       %b       | %b        %b        FAIL",
                         i+1, reset, enable, input_a, input_b, expected, output_data);
            end
        end
        $display("TOTAL: %0d PASS, %0d FAIL out of 16", pass_count, fail_count);
        $finish;
    end
endmodule

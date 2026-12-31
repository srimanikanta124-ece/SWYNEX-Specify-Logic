module digital_controller (
    input  reset,
    input  enable,
    input  input_a,
    input  input_b,
    output output_data
);
    assign output_data = (~reset) & enable & input_a & input_b;
endmodule

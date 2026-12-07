`timescale 1ns/1ps

module mux161_test;

reg i0, i1, i2, i3, i4, i5, i6, i7;
reg i8, i9, i10, i11, i12, i13, i14, i15;
reg s0, s1, s2, s3;
wire out;

mux161 uut (
    .i0(i0), .i1(i1), .i2(i2), .i3(i3),
    .i4(i4), .i5(i5), .i6(i6), .i7(i7),
    .i8(i8), .i9(i9), .i10(i10), .i11(i11),
    .i12(i12), .i13(i13), .i14(i14), .i15(i15),
    .s0(s0), .s1(s1), .s2(s2), .s3(s3), .out(out)
);

initial begin
    $monitor("Time = %0t | select = %b%b%b%b | out = %b",
             $time, s3, s2, s1, s0, out);

    {i15, i14, i13, i12, i11, i10, i9, i8,
     i7, i6, i5, i4, i3, i2, i1, i0} = 16'b1010101010101010;
    s3 = 0; s2 = 0; s1 = 0; s0 = 0; #10;
    s3 = 0; s2 = 0; s1 = 0; s0 = 1; #10;
    s3 = 0; s2 = 0; s1 = 1; s0 = 0; #10;
    s3 = 0; s2 = 0; s1 = 1; s0 = 1; #10;
    s3 = 0; s2 = 1; s1 = 0; s0 = 0; #10;
    s3 = 0; s2 = 1; s1 = 0; s0 = 1; #10;
    s3 = 0; s2 = 1; s1 = 1; s0 = 0; #10;
    s3 = 0; s2 = 1; s1 = 1; s0 = 1; #10;
    s3 = 1; s2 = 0; s1 = 0; s0 = 0; #10;
    s3 = 1; s2 = 0; s1 = 0; s0 = 1; #10;
    s3 = 1; s2 = 0; s1 = 1; s0 = 0; #10;
    s3 = 1; s2 = 0; s1 = 1; s0 = 1; #10;
    s3 = 1; s2 = 1; s1 = 0; s0 = 0; #10;
    s3 = 1; s2 = 1; s1 = 0; s0 = 1; #10;
    s3 = 1; s2 = 1; s1 = 1; s0 = 0; #10;
    s3 = 1; s2 = 1; s1 = 1; s0 = 1; #10;

    $finish;
end

endmodule

`timescale 1ns/1ps

module mux81_test;

reg i0, i1, i2, i3, i4, i5, i6, i7;
reg s0, s1, s2;
wire out;

mux81 uut (
    .i0(i0), .i1(i1), .i2(i2), .i3(i3),
    .i4(i4), .i5(i5), .i6(i6), .i7(i7),
    .s0(s0), .s1(s1), .s2(s2), .out(out)
);

initial begin
    $monitor("Time = %0t | inputs = %b%b%b%b%b%b%b%b | select = %b%b%b | out = %b",
             $time, i7, i6, i5, i4, i3, i2, i1, i0, s2, s1, s0, out);

    {i7, i6, i5, i4, i3, i2, i1, i0} = 8'b10101010;
    s2 = 0; s1 = 0; s0 = 0; #10;
    s2 = 0; s1 = 0; s0 = 1; #10;
    s2 = 0; s1 = 1; s0 = 0; #10;
    s2 = 0; s1 = 1; s0 = 1; #10;
    s2 = 1; s1 = 0; s0 = 0; #10;
    s2 = 1; s1 = 0; s0 = 1; #10;
    s2 = 1; s1 = 1; s0 = 0; #10;
    s2 = 1; s1 = 1; s0 = 1; #10;

    $finish;
end

endmodule

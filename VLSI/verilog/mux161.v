`timescale 1ns/1ps

module mux161 (
    input i0,
    input i1,
    input i2,
    input i3,
    input i4,
    input i5,
    input i6,
    input i7,
    input i8,
    input i9,
    input i10,
    input i11,
    input i12,
    input i13,
    input i14,
    input i15,
    input s0,
    input s1,
    input s2,
    input s3,
    output out
);

assign out = ({s3, s2, s1, s0} == 4'b0000) ? i0 :
             ({s3, s2, s1, s0} == 4'b0001) ? i1 :
             ({s3, s2, s1, s0} == 4'b0010) ? i2 :
             ({s3, s2, s1, s0} == 4'b0011) ? i3 :
             ({s3, s2, s1, s0} == 4'b0100) ? i4 :
             ({s3, s2, s1, s0} == 4'b0101) ? i5 :
             ({s3, s2, s1, s0} == 4'b0110) ? i6 :
             ({s3, s2, s1, s0} == 4'b0111) ? i7 :
             ({s3, s2, s1, s0} == 4'b1000) ? i8 :
             ({s3, s2, s1, s0} == 4'b1001) ? i9 :
             ({s3, s2, s1, s0} == 4'b1010) ? i10 :
             ({s3, s2, s1, s0} == 4'b1011) ? i11 :
             ({s3, s2, s1, s0} == 4'b1100) ? i12 :
             ({s3, s2, s1, s0} == 4'b1101) ? i13 :
             ({s3, s2, s1, s0} == 4'b1110) ? i14 : i15;

endmodule

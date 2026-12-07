`timescale 1ns/1ps

module mux81 (
    input i0,
    input i1,
    input i2,
    input i3,
    input i4,
    input i5,
    input i6,
    input i7,
    input s0,
    input s1,
    input s2,
    output out
);

assign out = ({s2, s1, s0} == 3'b000) ? i0 :
             ({s2, s1, s0} == 3'b001) ? i1 :
             ({s2, s1, s0} == 3'b010) ? i2 :
             ({s2, s1, s0} == 3'b011) ? i3 :
             ({s2, s1, s0} == 3'b100) ? i4 :
             ({s2, s1, s0} == 3'b101) ? i5 :
             ({s2, s1, s0} == 3'b110) ? i6 : i7;

endmodule

`timescale 1ns/1ps

module full_adder4_test;

reg [3:0] a;
reg [3:0] b;
reg cin;
wire [3:0] sum;
wire cout;

full_adder4 uut (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin
    $monitor("Time = %0t | a = %b | b = %b | cin = %b | cout = %b | sum = %b",
             $time, a, b, cin, cout, sum);

    a = 4'b0000; b = 4'b0000; cin = 0; #10;
    a = 4'b0001; b = 4'b0010; cin = 0; #10;
    a = 4'b0101; b = 4'b0011; cin = 0; #10;
    a = 4'b1111; b = 4'b0000; cin = 1; #10;
    a = 4'b1111; b = 4'b0001; cin = 0; #10;
    a = 4'b1111; b = 4'b1111; cin = 1; #10;

    $finish;
end

endmodule

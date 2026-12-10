// gedit fun.v
module fun (
    input wire A,
    input wire B,
    output wire F
);
    assign F = (~A) | B; // F = A' + B
endmodule

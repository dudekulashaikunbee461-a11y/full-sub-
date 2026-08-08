// 1-Bit Full Subtractor
// Inputs : A, B, Bin (Borrow In)
// Outputs: Diff (Difference), Bout (Borrow Out)

module full_subtractor (
    input  A,
    input  B,
    input  Bin,
    output Diff,
    output Bout
);

    // Difference
    assign Diff = A ^ B ^ Bin;

    // Borrow Out
    assign Bout = (~A & B) | (~A & Bin) | (B & Bin);

endmodule
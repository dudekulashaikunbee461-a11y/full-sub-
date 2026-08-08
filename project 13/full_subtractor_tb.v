`timescale 1ns / 1ps

module full_subtractor_tb;

    // Testbench inputs
    reg A;
    reg B;
    reg Bin;

    // Testbench outputs
    wire Diff;
    wire Bout;

    // Instantiate the Full Subtractor
    full_subtractor uut (
        .A(A),
        .B(B),
        .Bin(Bin),
        .Diff(Diff),
        .Bout(Bout)
    );

    // Apply all possible input combinations
    initial begin

        $display("Full Subtractor Testbench");
        $display("-------------------------");
        $display(" A  B  Bin | Diff  Bout");
        $display("-------------------------");

        A = 0; B = 0; Bin = 0;
        #10;
        $display(" %b  %b   %b  |  %b     %b", A, B, Bin, Diff, Bout);

        A = 0; B = 0; Bin = 1;
        #10;
        $display(" %b  %b   %b  |  %b     %b", A, B, Bin, Diff, Bout);

        A = 0; B = 1; Bin = 0;
        #10;
        $display(" %b  %b   %b  |  %b     %b", A, B, Bin, Diff, Bout);

        A = 0; B = 1; Bin = 1;
        #10;
        $display(" %b  %b   %b  |  %b     %b", A, B, Bin, Diff, Bout);

        A = 1; B = 0; Bin = 0;
        #10;
        $display(" %b  %b   %b  |  %b     %b", A, B, Bin, Diff, Bout);

        A = 1; B = 0; Bin = 1;
        #10;
        $display(" %b  %b   %b  |  %b     %b", A, B, Bin, Diff, Bout);

        A = 1; B = 1; Bin = 0;
        #10;
        $display(" %b  %b   %b  |  %b     %b", A, B, Bin, Diff, Bout);

        A = 1; B = 1; Bin = 1;
        #10;
        $display(" %b  %b   %b  |  %b     %b", A, B, Bin, Diff, Bout);

        $display("-------------------------");
        $finish;

    end

endmodule
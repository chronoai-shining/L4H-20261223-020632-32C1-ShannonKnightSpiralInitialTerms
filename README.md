# The first sixty-one terms and opening diagram of Shannon’s binary knight spiral

## Original statement

Start at the origin of the integer lattice and take unit steps right, up, left and down in repeated cycles. The successive runs have lengths $1,1,2,2,3,3,\ldots$. Call two cells a knight’s move apart if their absolute coordinate differences are $(1,2)$ or $(2,1)$.

Write $a(0)=0$ as a single zero at the origin. At each later step choose the least unused positive integer whose ordinary binary expansion can be appended along the spiral, one bit per cell, most significant bit first. To test a candidate, also put a temporary $1$ in the cell immediately after its last bit. Among all the ones in the earlier terms, the candidate and this extra cell, no two may be a knight’s move apart. The temporary cell is the first cell of the next term.

For indices $0$ through $60$ in order, the terms are

    0, 1, 32, 2, 64, 3, 1024, 16, 8, 68,
    4, 6, 5, 48, 10, 128, 12, 18, 4096, 34,
    40, 256, 512, 130, 66, 42, 17, 9, 96, 33,
    24, 14, 11, 258, 136, 520, 260, 8192, 2048, 72,
    138, 131072, 100, 528, 2080, 20, 514, 160, 36, 65,
    104, 73, 19, 67, 21, 26, 168, 74, 162, 1028,
    288

The first $56$ bits occupy the following rectangle. Rows run from top to bottom, with the origin in row four, column four.

    01000011
    00000001
    01001000
    11001101
    01001000
    00000001
    01001001

The first three terms are $0,1,32$. Cells $2$ and $3$ may both contain ones. Each of cells $5$ through $8$ is a knight’s move from cell $2$ or $3$, while cell $9$ is clear of both. Both $2$ and $3$ would require a leading one in cell $5$ for the next term. The word $100000$ for $32$ leaves cell $9$ for the next term.

## Source or original work

Scott R. Shannon published the terms and diagram in OEIS A396603 and supplied an extended table through index one thousand.

## Definitions and assumptions

Indices start at $0$. Cells are numbered from $1$ in order of traversal. Each term contributes exactly its own bits, with no separators.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Does Shannon’s binary square spiral avoiding knight moves contain every nonnegative integer?

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A396/A396603.seq

Paper 6b2b176d5291bc5a93a93076 / 3 / root

SHA-256: 61c0f99794dd2b5a9ab0cdc17c9a80e4bec893bee155fa040eb9716b4a63873c

OEIS A396603, revision 16, lines 2 to 6, 10 to 29 and 32, the terms from index zero through sixty, diagram and first three examples

%S A396603 0,1,32,2,64,3,1024,16,8,68,4,6,5,48,10,128,12,18,4096,34,40,256,512,
%T A396603 130,66,42,17,9,96,33,24,14,11,258,136,520,260,8192,2048,72,138,
%U A396603 131072,100,528,2080,20,514,160,36,65,104,73,19,67,21,26,168,74,162,1028,288
%N A396603 Lexicographically earliest sequence of distinct nonnegative integers whose binary values, when written on a square spiral, one bit per square, high order bits first, contain no pair of 1 bits that are a knight's move apart.
%C A396603 After a(0) = 0 when determining the next term in the sequence one must not only ensure that it contains no 1 bits that are a knight's move apart from any previous 1 bit, including the earlier 1 bits in the term itself, but also that the next square after the end of the term is not a knight's move apart from any previous 1 bit as the next term must begin with a 1 bit.
%C A396603 It is conjectured that the sequence contains all nonnegative integers.
%H A396603 Scott R. Shannon, <a href="/A396603/b396603.txt">Table of n, a(n) for n = 0..1000</a>
%H A396603 Scott R. Shannon, <a href="/A396603/a396603.png">Image of the first 1000 terms on the square spiral</a>. The 1 bits are black while the 0 bits are light gray. The bits that comprise each term are connected by a red line.
%e A396603 The spiral begins:
%e A396603 .
%e A396603                                 .
%e A396603     0---1---0---0---0---0---1   1
%e A396603     |                       |   |
%e A396603     0   0---0---0---0---0   0   1
%e A396603     |   |               |   |   |
%e A396603     0   1   0---0---1   0   0   0
%e A396603     |   |   |       |   |   |   |
%e A396603     1   1   0   0---1   1   0   1
%e A396603     |   |   |           |   |   |
%e A396603     0   1   0---0---1---0   0   0
%e A396603     |   |                   |   |
%e A396603     0   0---0---0---0---0---0   1
%e A396603     |                           |
%e A396603     0---1---0---0---1---0---0---1
%e A396603 .
%e A396603 a(0) = 0 by definition.
%e A396603 a(1) = 1 as there are no 1 other bits on the spiral, and the third square, the next square after the end of a(1) = 1, can contain a 1 bit as it is not a knight's move away from any existing 1 bit.
%e A396603 a(2) = 32. The 5th square cannot contain a 1 bit as it is a knight's move away from the 2nd square which contains a 1 bit, so a(2) cannot be 2 or 3. Likewise the 6th, 7th and 8th square cannot contain a 1 bit, leaving 32 as the smallest number that contains no 1 bits in these squares while allowing a 1 bit in the 9th square to start the fourth term.
%Y A396603 Cf. A396604 (start at 1), A007088, A396607, A396608, A394166.
%K A396603 nonn,base
%O A396603 0,3

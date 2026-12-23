# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The first sixty-one terms and opening diagram of Shannon’s binary knight spiral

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

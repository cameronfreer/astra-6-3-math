# Assembly notes for X1–X6

Append these files in order to the manuscript, without the standalone xcheck preamble.

1. xreg.tex (defines \xLean and starts the X part).
2. xpad.tex.
3. xphase.tex (already contains the current disk construction).
4. xtheta.tex.
5. xvar.tex.
6. xheat.tex.

The earlier xdisk.tex is superseded. Every live reference to the disk construction now uses (XD.1)–(XD.2). External labels needed are the tensor sections, ycauchy in Y3, and the base manuscript commands \sourceA, \Part and \size, if used. Existing notation such as \Q and \C follows the base preamble.

Use substitutions.json on the body before inserting these files. It is an array of objects with old, new and count fields, checked to match each old string exactly once in v18 and v20 after LF conversion. In JavaScript use a callback replacement so math dollars are literal. Items 1–3 give the H3b–d overview if retained. Items 4–7 identify proved inputs and the integrated first variation, 8–9 use X6 in A5, 10–14 use the X3–X4 disks and corrections in E1–E2 and 15–20 apply the same constants in C3. If the overview is being replaced globally, skip only the corresponding rewrites that have already been made.

For the older RG07 replace the Brownian-style assertion by the XD.2 moment bound at hole radius $(3/4)e^{-2k}$ and tolerance below $e^{-2k}/4$. For RG12 use the deterministic X6 estimate $24(R+1)\sqrt E$ within $32(R+1)\sqrt E$. Point E3 to X4 for mask identification, gauge, regularity and heat. If editing C3's grid count, use exact doubled spacing $2/M$ with multiplicity two per coordinate for $M\ge2$ and the trivial singleton bound when $M=1$. In either case the mass of an interval of length $2t$ is at most $2t+2/M$.

Stage REGISTERS-FIXED.md alongside REGISTERS.md with LEAN.md, SOURCES.md and TENSOR.md. Include all twelve names from used.txt in the joint export check. Two are corroborating declarations, as marked in the inventory. No computational step of the mathematical argument depends on validate.mjs or the xcheck harness. Those are checks of source assembly only.

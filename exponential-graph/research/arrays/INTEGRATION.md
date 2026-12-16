# Integration checklist for presentations and arrays

Insert `T0.tex` at the beginning of the arithmetic comparison part before T1. Its only new command is `\arraysLean`. Its section label is `arrays:fixed`. The external cross-references are `tensor:cat`, `tensor:wire`, `tensor:W`, `yrecenter` and `ycauchy`. The proof also uses A2 and E4 by printed name. The recentering result at the full cap width suffices.

Apply the 19 exact substitutions in `edits.json` to v18. Each old string occurs once in the given segment. The line number identifies the original location and is unnecessary for matching. Use literal replacement, for example `src.replace(old, () => replacement)` in JavaScript. The affected segments are E4, T1, T2, T4, T5a, T5b and C5. These substitutions preserve the direct triangular check in T5a and replace the four-line midpoint, the ambiguous radius of the disk in T4 and the two-midpoint fourth-moment argument.

In the overview of dependencies, replace H5a, H5c and H5d by pointers to the proofs, for example as follows.

```tex
\paragraph{H5a. Presentations.}
The presentation and common factor rules are given in
Sections~\ref{tensor:cat} and \ref{arrays:fixed}.
A2 and T1 give the reading formula. The quotient separation,
change of group law and geodesic removal are treated in
Sections~\ref{yrecenter}, \ref{arrays:fixed} and T2.

\paragraph{H5c. Finite diagrams.}
Sections~\ref{yrecenter}, \ref{ycauchy} and \ref{arrays:fixed}
give the simultaneous realization used in T4, including the
finite old bottom, normalization after replication and the
boundary mesh. The meromorphic comparison is applied in T4.

\paragraph{H5d. Arrays.}
Section~\ref{arrays:fixed} proves the array and conditioning
estimates, gives the uniform holomorphic approximation with
its order bounds and the explicit two-circle estimate, and
constructs the signed midpoint. T5a--T5b and C5 give the
window counts, rank losses and arithmetic presentation.
```

Link the revision ledger `ARRAYS.md` at AR01, AR02, AR06, AR07, AR08 and AR09. In the current AR09 replace the initial finite-field construction by the sentence “For every binary register use the involutory bit shear and the centered signed companion at the midpoint in T0.” Preserve previous verdicts under the earlier version. Any references to the two successive GHZ midpoints in the current ledger should now refer to the template call estimate in T0. In AR08 and AR09 use the new labels for the array laws and the formal comparison. The proof of AR07 uses the polygon on the full closed disk from L6. The proof of AR02 uses a section change at split products and reading endpoints only.

The proof manifest is `used.txt`. The command `node work/leanroute/match.mjs work/leanroute/ZP-index.tsv work/arrays/used.txt` returned 19 matches and zero misses. The scan identifies declarations. It is separate from the upstream proof-checking evidence and from the mathematical application checks in `ARRAYS.md`.

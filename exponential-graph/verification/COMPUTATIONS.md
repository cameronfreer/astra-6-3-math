# Reproducing the checks

Work from the directory containing [README](../README.md) using a checkout with unmodified file bytes. Run the scripts with Node.js 24.24.0. They use the standard library. The shell blocks below use POSIX syntax. On other platforms the same programs accept native paths. Use new temporary paths for generated files.

**Role of computation.** No mathematical implication in the [claim inventory](CLAIMS.md) requires an essential numerical computation. The arguments are proofs with specified finite procedures. K1–K3 check examples and working calculations. K4–K6 check versions, typesetting and provenance. In particular a positive comparison of identifiers or a negative test cannot justify the translation of a formal statement. That work is recorded in the manuscript and [source inventory](SOURCES.md).

All project inputs, programs, expected output files and the distributed PDF have SHA-256 values in the [manifest](../SHA256SUMS). The manifest itself is bound by the tagged tree. The commands used for the small calculations and their output are in [EXAMPLES.txt](EXAMPLES.txt). The full offline entry point is

```sh
node scripts/check.mjs
```

The [driver](../scripts/check.mjs) verifies each listed file, the principal relative links in Markdown, the name and range tables against the local documents, the PDF envelope, historical replay, the indexing checks, rejection tests and regenerated example data. It checks byte identity of the latter against the manifest. It needs a writable temporary directory. It neither runs TeX nor retrieves any proofs.

## K1. Dyadic enclosures

```sh
node examples/tower.cjs 13
node examples/tower.cjs --examples new.json
node examples/verify.cjs new.json
```

The [generator](../examples/tower.cjs) uses BigInt arithmetic. For each height 0 through 13 it writes the successful precision $p$, the grid numerators of the image bounds at all the preceding steps of that trial, the floor and the parity, as unsigned decimal strings. [examples.json](../examples/examples.json) also contains the successive square-root bounds at the precisions used. The grid denominator is $Q=2^p$. Height zero is separate. At positive heights $p$ doubles from 16 until the trial succeeds. A previous upper numerator exceeding $pQ$ abandons the trial before exponentiation.

The [checker](../examples/verify.cjs) recovers the root enclosures from $a^2\le Ql$ and $Qh\le b^2$ at each step, starting from the numerator $3Q/2$ on both sides. For each endpoint it multiplies the selected numerators and the integer power exactly, comparing by cross multiplication. Monotonicity gives the inclusion for the next step. Strict containment between consecutive integers proves the tabulated value. The checker rejects a bad root, a bad image, a bracket touching an integer, a shifted floor and a flipped parity. Successful precisions for the fourteen rows are $0$, then ten occurrences of $16$, then $32,32,128$. The last floor is $1499263005586576$ and the bracket width is $2389400062216965053828/2^{128}$.

## K2. Series implementation and second endpoint test

```sh
node examples/series.cjs examples/examples.json
node scripts/series-negative.mjs
```

[series.cjs](../examples/series.cjs) implements the rational recursions in Corollary 10.5 and [AR04](reviews/arrows.md) at precisions $16,32,64,128$. It uses the identity $\log(3/2)=2\sum_{j\ge0}5^{-2j-1}/(2j+1)$, binary splitting and short blocks in the exponent. A separate calculation at scale $R=2^{3p}$ bounds the same logarithm by rounding each of the first $p$ terms down and allowing $p+1$ units for accumulated error and the geometric tail. At a fractional argument times this logarithm bounded above by $1/2$, the exponential tail from order $3p+2$ is bounded by $2^{-3p-1}<1/R$. Directed iteration of the term recurrence with one extra unit on the upper side therefore checks each endpoint. This applies to both sets of image enclosures, including intermediate steps of the recorded successful dyadic trials. The two final intervals must intersect after rescaling.

At height 12 the series method gives $86+[7203,42840]/65536$. At height 13 its two remainders over $2^{128}$ are the integers in the last series row of [EXAMPLES](EXAMPLES.txt). The [ten rejection tests](../scripts/series-negative.mjs) cover record length, index, initial value, last floor, parity, precision, path length, lower bound, upper bound and strictness. The series checker consumes the image rows. K1 is responsible for the root tables. The checks establish these finite rows only. Neither program computes height 14 in these tests. The mathematical bit model has unbounded tapes, whereas the implementations are subject to finite memory and integer size limits.

## K3. Finite index tests

```sh
node scripts/indices.mjs
```

The [index checker](../scripts/indices.mjs) tests the carry convention of X2–X3 for $H=1,2,4,8$ on every ordered pair modulo $32H$, endpoint multiplicities of the signed residues for powers of two from 2 through 2048, and vertex and ancestor indices for every square of radius 1 through 128 in the activation calculation. These are 87,040 pairs, 4,094 classes and 2,862,208 vertices. The deliberately omitted carry, wrong endpoint multiplicity and missing ancestor fail their tests. The checker also verifies the SHA-256 of the separate JavaScript calculation in [PRF-20](reviews/front.md) before running it and comparing all 14 rows, including both margins at positive height. Integer index operations on Number in the bounded tests are exact within their displayed ranges. The proof for general indices is algebraic.

## K4. Research versions

```sh
node scripts/replay.mjs
node scripts/replay.mjs restored
```

The [replay code](../scripts/replay.mjs) reads [EDITIONS.tsv](../research/EDITIONS.tsv) and [VERSIONS.tsv](../research/history/VERSIONS.tsv). The second invocation additionally writes all the article editions to a new directory. The program checks 194 original and 20 edited files, v4, 25 successive patches and v30. It checks patch offsets, context and counts and rejects wrong old text, wrong counts and incorrect destination offsets. For v24 onward [segment lengths](segments) describe the historical component order in lines, counting the empty field after the final newline. The script checks totals and selected landmarks. The original hashes of edited inputs document provenance. Replay checks the distributed editions, without claiming recovery of omitted information.

## K5. Manuscript and guide

The distributed build used pdfTeX 3.141592653-2.6-1.40.27 (MiKTeX 25.3), LaTeX2e 2024-11-01 patch level 2 and Poppler 26.11.0. The TeX is self-contained apart from standard packages. Run in a fresh directory to avoid stale auxiliary files.

```sh
mkdir build
cp manuscript/exponential-graph.tex build/
(
  cd build || exit 1
  for pass in 1 2 3 4
  do
    pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape -file-line-error exponential-graph.tex || exit 1
  done
)
pdfinfo build/exponential-graph.pdf
node scripts/proof-map.mjs build/exponential-graph.aux
```

The recorded output has 370 pages. The final run had no undefined references or overfull or underfull boxes. The epstopdf warning concerns disabled shell escape. No external figure conversion is needed. [proof-map.mjs](../scripts/proof-map.mjs) compares 185 unique labels, including 89 sections, to the distributed [proof guide](PROOF-MAP.md). Adding a new output filename writes a regenerated guide instead. The page comparison uses the same TeX build. PDF metadata, fonts or pagination can differ in another distribution. The distributed hashes refer to the included files.

## K6. Pinned proofs, reported module sets and export

The dated source identities, revision comparison and scope of external kernel checks are in [LP1–4](../research/leanroute/lean-provenance.md). The two reports are [Effective Zilber–Pink](https://math.mit.edu/~drew/zilber-pink/) and [Schanuel](https://math.mit.edu/~drew/schanuel/). Retrieve the [pinned mathematics repository](https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676) without newline translation. Supply the root that contains both `lean` and `preprints`. The downloaded source archive used here had SHA-256 `c04b9fe441191641d0fb708e4259c91ac4d9f558d4bc61572f2b94cedcf46449`. The pin and the source-file hashes govern comparison if GitHub regenerates its compression.

```sh
pin=d8a83e95f2784780115951f4e26343f0de305676
mkdir proof-inputs
cd proof-inputs || exit 1
curl -fL "https://codeload.github.com/openai/math/tar.gz/$pin" -o math.tar.gz
tar -xzf math.tar.gz
for row in zp:zilber-pink s:schanuel
do
  key=${row%%:*}
  site=${row#*:}
  for name in modules.txt axioms.log scan.txt challenge-files.sha256
  do
    curl -fL "https://math.mit.edu/~drew/$site/logs/$name" -o "mit-$key-$name" || exit 1
  done
done
exportfile=EffectiveZilberPink.solution.ndjson.zst
curl -fL "https://math.mit.edu/~drew/zilber-pink/exports/$exportfile" -o "$exportfile"
cd ..
node --max-old-space-size=6800 scripts/verify-export.mjs "proof-inputs/$exportfile" proof-inputs/index.tsv
node scripts/check-sources.mjs "proof-inputs/math-$pin" proof-inputs proof-inputs/index.tsv
```

The export file is about 597 MB compressed. Allow several GB of memory for the streaming index. The compressed SHA-256 was `28000c3d12893f15e5bb69070f903734d12e2518fe4be766a853703bc07dd509`. The [export checker](../scripts/verify-export.mjs) checks the published decompressed SHA-256 `18efc65b3565c1260761fedb5255c4e976b33db2b7a799b87a6402af27d1eb81` over 4,700,433,630 bytes. The [result](lean/EXPORT.txt) records 85,001,906 lines, the two effective conclusions and the three declared axioms. The parser indexes names without checking types or proof terms. The generated file has 162,389 entries and SHA-256 `f1b863b65b228da69b648dd573243ed589c72b6f22bd2eade373f2fbc379e239`.

The [source driver](../scripts/check-sources.mjs) verifies all eight report input digests using [verify-lean.mjs](../scripts/verify-lean.mjs), checks source fingerprints, challenge files and [project imports](../scripts/check-imports.mjs), and compares the [named applications](lean/DECLARATIONS.txt) with the export index using [match.mjs](../scripts/match.mjs). It then uses [source-ranges.mjs](../scripts/source-ranges.mjs) with `pdfinfo -url` to check that every line reference to the pinned sources in the TeX occurs in the PDF and conversely. A fourth argument names a new output directory for regeneration. Without it the program compares with the release files. It rejects a nonexistent theorem name, an out-of-range line and a nonexistent module.

[CHECKS.txt](lean/CHECKS.txt) records both module counts and raw text hits. The latter include ordinary words in comments. The provenance record distinguishes this from the axiom checks. [MATCHES.tsv](lean/MATCHES.tsv) records 173 distinct entries from 180 occurrences in the six application lists. [RANGES.tsv](lean/RANGES.tsv) records 343 explicit uses, 329 distinct destinations in 123 Lean and five TeX files. The scripts do not determine which hypotheses follow at a mathematical application. No local Lean kernel replay of the export or formal verification of the new article is claimed. Reproduction needs the named external snapshots if a report site is updated. A digest mismatch requires investigation before substituting new evidence.

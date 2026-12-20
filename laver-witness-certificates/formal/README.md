# Lean supplement

From the repository root, with elan and Lean 4.36.0 installed, run

```sh
deps=$(mktemp -d)
git clone https://github.com/Rogerhu12/laver-reflection "$deps/hu"
git clone --branch research/laver-random-endomorphisms https://github.com/cameronfreer/astra-6-3-math "$deps/fork"
bash laver-witness-certificates/formal/check.sh "$deps/hu" "$deps/fork"
```

[check.sh](check.sh) builds the pinned finite dependencies and all three local modules in a temporary directory. [Audit](Audit.lean) compares sixteen declarations with [axioms.txt](axioms.txt). Only standard axioms occur. [Cutoffs](Cutoffs.lean) can also be checked alone with `lean -DwarningAsError=true Cutoffs.lean` inside this directory. It needs no external project. [Certificates](Certificates.lean) is the application to the earlier table development. [Progressions](Progressions.lean) proves the odd-step and missing-label tests, including the 33-term example.

[Proof inventory](../verification/CLAIMS.md) · [Inputs](../verification/SOURCES.md)

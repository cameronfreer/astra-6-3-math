# Non-tightness of Kelley–Morse theory with Global Choice

[Read the paper](manuscript/km-nontightness.pdf) · [TeX source](manuscript/km-nontightness.tex) · [Version 1.0.0](verification/RELEASE.md)

A theory is **tight** if any two bi-interpretable deductively closed extensions in its language are equal. Here both sets and classes can be interpreted by classes modulo definable equivalence relations.

**Theorem A.** If Kelley–Morse theory is consistent, then

$$
\mathsf{KM}+\mathsf{GC}+\mathsf{CC}_{\omega}+(V=L)
$$

is not tight. There are distinct computably enumerable extensions with parameter-free bi-interpretations, witnessed by two countable models with exactly the same sets. In a second pair, over the theory without the $V=L$ axiom, the two extensions give opposite answers to $V=L$.

The models have full impredicative comprehension. They can choose class witnesses for countable families, including formulas with class quantifiers and parameters. They fail choice for a particular $\omega_1$-indexed family of trees. Section 11 shows how to prescribe the first failure at any uncountable regular cardinal of the ground below the height of the set universe.

**Theorem B.** If KM has a $\beta$-model, both pairs can be realized by countable transitive $\beta$-models of the same ordinal height.

**Theorem C.** Mutually interpretable transitive models of KM agree on $V_{\omega+\omega}$. Under the $\beta$-model hypothesis, a further pair first disagrees at $V_{\omega+\omega+1}$ and has different first-order set theories.

## The argument

One tree on each side supplies representatives of every set and class on the other side. Branches through auxiliary trees record equality, membership and the isomorphism with the double interpretation. Sections 3–8 construct the class domains and verify comprehension by induction on the quantifier depth of each formula. Section 9 passes to effective axiom lists. Section 10 and Appendix A derive the necessary weak constructible ground and handle nonstandard models. Section 12 proves the sharp rank bound.

The paper uses ordinary two-sorted first-order semantics. It assumes neither full second-order semantics nor equality-preserving interpretations. The non-tightness result does not extend by this argument to class choice for arbitrary set-indexed families.

## Verification

[Protocol_A tracked author verification](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md) · AI-generated research manuscript · No independent peer review or formal verification.

- [Statements, hypotheses and conventions](PROJECT.md)
- [Proof inventory](verification/CLAIMS.md) and [background arguments](verification/FOUNDATIONS.md)
- [Source checks](verification/SOURCES.md) and [findings and resolutions](verification/FINDINGS.md)
- [Release and reproduction details](verification/RELEASE.md) · [SHA-256 manifest](SHA256SUMS)

With Python 3.12 and pdfLaTeX available, run the following from this directory.

```sh
python scripts/verify.py --self-test
python scripts/build.py
```

The first command verifies the files and tests the checker on deliberately invalid inputs. The second builds the paper in a fresh directory with shell escape disabled.

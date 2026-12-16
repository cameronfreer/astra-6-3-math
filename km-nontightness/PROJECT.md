# Non-tightness of Kelley–Morse theory with Global Choice

[Manuscript](manuscript/km-nontightness.pdf) · [TeX](manuscript/km-nontightness.tex) · [Claim inventory](verification/CLAIMS.md) · [Release record](verification/RELEASE.md)

## Conventions

Use ZFC in the metatheory. Use a two-sorted first-order language for sets and classes. KM here has ZF in the set sort, extensionality for classes, Replacement for images of sets by class functions and impredicative class comprehension, with parameters of both sorts. KMC adds a class bijection from the ordinals to the sets. Thus the result also addresses the convention which includes Global Choice in the name “KM”.

Tightness compares deductively closed extensions in this same language. Allow a definable equivalence relation on a definable domain for each interpreted sort. Both domains in this project use one class variable apiece. An isomorphism is a definable relation on representatives saturated for the two equivalences and inducing an isomorphism on quotients. Require parameter-free interpretations and return isomorphisms. All schemes range over the standard finite formulas, with quantifiers in a model ranging over its entire domains.

Write $\mathsf{CC}_\nu$ for the scheme which, given a class witness for each $j<\nu$, collects witnesses as the sections of one class. Parameters of both sorts and class quantifiers are allowed. For a variable bound $\chi$, the scheme $\mathsf{CC}_{<\chi}$ quantifies over every ordinal $\nu<\chi$ in the model. Failure at a fixed bound is witnessed by one family of binary class trees.

## Targets and hypotheses

**T1 · Non-tightness.** From consistency of KM produce two distinct bi-interpretable computably enumerable extensions of $\mathsf{KMC}+\mathsf{CC}_\omega+V=L$, with countable model witnesses having identical sets. Produce a second pair of extensions of $\mathsf{KMC}+\mathsf{CC}_\omega$ disagreeing on the set sentence $V=L$. Include failure of $\mathsf{CC}_{\omega_1}$ on all sides. Allow ill-founded models and nonstandard integers.

**T2 · Well-founded witnesses.** From existence of a set-sized $\beta$-model of KM produce both pairs with countable transitive $\beta$-models of common ordinal height. Here $\beta$-correctness refers to class relations judged well-founded by the two-sorted model.

**T3 · First failure.** Given the countable constructible ground of the paper with largest cardinal $\kappa$, realize every internally uncountable regular $\chi<\kappa$ as the first failure of ordinal-indexed class choice in either construction. Recover the bound without parameters. Derive the stated versions for fixed finite successor alephs, definable cardinals in the constructible set universe and the successor cardinal of the first elementary rank in the common-set example. Distinguish realization in a model from naming a particular possibly undefinable ground ordinal by an axiom of the theory.

**T4 · Least rank of disagreement.** Prove agreement on $V_{\omega+\omega}$ for any two transitive models of KM which interpret each other. From a $\beta$-model of KM obtain a pair of parameter-free bi-interpretable countable $\beta$-models of $\mathsf{KMC}+\mathsf{CC}_\omega$ with distinct set theories whose sets first differ at $V_{\omega+\omega+1}$. These are a further pair. The rank bound does not require either model in this example to satisfy $V=L$.

The hypotheses above are part of the targets. No existence of an inaccessible in the metatheory, Class Choice in the input or transitive ground for T1 is assumed. The targets exclude full second-order semantics, equality-preserving interpretations and any claim of non-tightness with choice for all set-indexed class families.

## Release

The release unit is the directory `km-nontightness/` in [elliotglazer/astra-6-3-math](https://github.com/elliotglazer/astra-6-3-math), tagged `km-nontightness-v1.0.0`. Include the complete TeX and PDF, proof and source inventories, findings, reproduction commands, release record and manifest. No theorem depends on software or an essential computation. The scripts build and check the artifacts. Exclude private notes, correspondence, conversations and third-party files.

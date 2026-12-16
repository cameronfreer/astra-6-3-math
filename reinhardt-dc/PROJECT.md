# Dependent choice and Reinhardt embeddings

[Manuscript](manuscript/reinhardt-dc.pdf) · [TeX](manuscript/reinhardt-dc.tex) · [Claim inventory](verification/CLAIMS.md) · [Release record](verification/RELEASE.md)

## Theories and representation

Use first-order set theory in the language of membership and a total unary function symbol $j$. The theory $\mathsf{ZFR}$ has ZF with Separation and Replacement for the expanded language, nontriviality of $j$, and the elementarity scheme for each **pure** membership formula and all finite tuples of set parameters. The uniform $\Sigma_1$ presentation and expanded Collection are addressed in §7.1. The scheme does not assert elementarity for formulas mentioning $j$.

$\mathsf{DC}$ is dependent choice for set-sized serial relations of length $\omega$, with any specified starting point. Higher lengths in Appendix D are local tools for an iteration over a rank model.

$\mathsf{ZFC}+I_0$ has a constant for a limit ordinal $\mu$ and a function symbol for an elementary embedding of $L(V_{\mu+1})$ into itself with critical point below $\mu$. Extend the symbol by the empty set outside that class. Use pure elementarity relativized to the class and the expanded schemes in the ambient ZFC. Appendix G gives both an interpretation of the function symbol and a definition from a set parameter. All consistency statements use recursive lists of first-order axioms and finite proofs. Arithmetic means first-order arithmetic on the von Neumann naturals.

## Targets

**T1 · Arithmetic conservation.** For every arithmetic sentence $\varphi$, transform a derivation of $\varphi$ from $\mathsf{ZFR}+\mathsf{DC}$ into a derivation from $\mathsf{ZFR}$. Verify in PA the two directions of the consistency equivalence. Include proofs for the expanded schemes and for dependent choice on arbitrary interpreted sets. The interpretation must work without an assumption that there is a transitive model.

**T2 · The consequence with choice.** Prove $\mathsf{ZFR}\vdash\operatorname{Con}(\mathsf{ZFC}+I_0)$, hence $\mathsf{PA}+\operatorname{Con}(\mathsf{ZFR})\vdash\operatorname{Con}(\mathsf{ZFC}+I_0)$. Supply the step with dependent choice for a global Reinhardt embedding in the same manuscript. No general theorem about an embedding just on $V_{\lambda+3}$ is required.

The targets have no additional conditional premises. They assert no consistency outright, no truth of DC in an arbitrary model of ZFR, and no conservation theorem for higher dependent choice or second-order arithmetic. No Berkeley cardinal or extra reflection axiom is assumed.

## Publication

The release unit is `reinhardt-dc/` in [elliotglazer/astra-6-3-math](https://github.com/elliotglazer/astra-6-3-math), tagged `reinhardt-dc-v1.0.0`. Include the single complete TeX source, PDF, proof and source inventory, findings, release record, build script, integrity checker and SHA-256 manifest. No proof step depends on a numerical computation. The build and integrity checks concern the files. Exclude private working materials, correspondence and third-party copies.

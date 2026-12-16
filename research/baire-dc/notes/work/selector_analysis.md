# Selector quotient analysis

17 October 2026. Continuation of an earlier analysis.

## Scope and status

Let
\[
T=\operatorname{RO}(\mathbb H_a*\mathbb H_b),\qquad
e_n=\|b(n)\text{ is odd}\|,
\]
where the second Hechler forcing is full in the extension by the first. Define
\[
r(n)=\begin{cases}a(2n)&e_n,\\a(2n+1)&\neg e_n,\end{cases}
\qquad S=\langle b,r\rangle^{\mathrm{complete}}.
\]
The remaining quotient's Knaster status is not resolved here. Two ZFC statements below have complete proofs.

1. The quotient \(T/S\) is atomless and adds the complementary selector on every nonzero cone.
2. A paired Hechler real determines a compact set all of whose branches, even branches appearing in further extensions, are Hechler generic over the ground model. Every fixed ground-model Hechler name for a real has its values on this entire compact set bounded by one real in the original Hechler extension.

The second statement supports a possible reorganization of the selector construction, but does not establish a full-Hechler factorization after reordering.

## The complementary selector is new on every cone

Define
\[
u(n)=\begin{cases}a(2n+1)&e_n,\\a(2n)&\neg e_n.\end{cases}
\]
Since \(b,r,u\) recover every coordinate of \(a\),
\[
T=\langle S\cup\{\|u(n)=k\|:n,k<\omega\}\rangle^{\mathrm{complete}}.
\]

**Proposition.** No positive condition in \(T\) forces \(u\) to equal an \(S\)-name for a real. Consequently
\[
S\Vdash T/G_S\text{ is atomless and adds }u\text{ on every cone}.
\]

**Proof.** Suppose otherwise. Strengthen a condition witnessing equality to a usual two-step condition
\[
q=(p,(t,\dot F)),\qquad p=(s,g),
\]
where \(s,t\) are decided finite stems, and suppose \(q\Vdash u=\dot y\) for an \(S\)-name \(\dot y\).

Choose \(n\geq |t|\) with \(2n+1\geq |s|\), and distinct integers \(k,l\geq g(2n+1)\). Let \(\tau\) exchange the values \(k,l\) at coordinate \(a(2n+1)\), leaving the other early coordinates unchanged. This induces an automorphism of the Hechler completion. It fixes the Boolean condition represented by \(p\), since both exchanged values satisfy its bound. Lift it through the full second stage by transporting names. The lifted automorphism fixes the canonical real \(b\).

Paste \(\tau\) on \(e_n\) and the identity on \(\neg e_n\), obtaining an automorphism \(\sigma\) of \(T\). It fixes \(b\) and \(r\), hence fixes \(S\) pointwise and fixes \(\dot y\). Therefore
\[
\sigma(q)\Vdash \sigma(u)=\dot y.
\]

On \(e_n\), \(\sigma(q)\) agrees with \(\tau(q)\). The conditions \(q\) and \(\tau(q)\) have the same early Boolean condition \(p\) and the same terminal stem \(t\). They have the common extension with terminal bound \(\max(\dot F,\tau\dot F)\). Strengthen its early part to force \(a(2n+1)=k\). Then decide the finitely many terminal bounds needed to extend \(t\) past \(n\), and choose its entry at \(n\) odd. This gives a positive condition below \(q\wedge\sigma(q)\wedge e_n\) which forces
\[
u(n)=k,\qquad \sigma(u)(n)=l.
\]
Both reals were forced equal to \(\dot y\), a contradiction.

An atomic quotient cone adds no sets. On such a cone \(u\) would equal a real from the \(S\)-extension, represented by an \(S\)-name after strengthening. The preceding argument excludes this on every cone. \(\square\)

This verifies that the selector meets the earlier analysis’s necessary atomlessness condition for its natural two-step envelope. Atomlessness alone gives no Knaster conclusion.

## Uniform genericity of the paired selection set

Use ordinary Hechler forcing with unrestricted finite stems. For a condition \((s,f)\), write
\[
[s,f]=\{x\in\omega^\omega:s\subseteq x\text{ and }(\forall j\geq|s|)\ x(j)\geq f(j)\}.
\]
These are the corresponding Boolean basic sets. Conditions may retain global lower bounds; the proof does not reset bound values on the stem while retaining a different ordering convention.

For an ordinary Hechler real \(a\) over \(V\), let
\[
K_a=\prod_{n<\omega}\{a(2n),a(2n+1)\}.
\]
This is compact in the usual product topology.

**Proposition.** In any further forcing extension of \(V[a]\), every \(x\in K_a\) is Hechler generic over \(V\). More precisely, for every dense open \(D\subseteq\mathbb H^V\), some finite family \(\{(w_i,f_i):i<m\}\subseteq D\), chosen in \(V[a]\), satisfies
\[
K_a\subseteq\bigcup_{i<m}[w_i,f_i].
\]
The inclusion continues to hold for branches appearing in further extensions.

**Proof.** Fix \(D\) and any source condition \((s,g)\) for \(a\). Extend \(s\) to even length \(2N\). The finite set of possible selected prefixes of length \(N\) is
\[
Z=\prod_{j<N}\{s(2j),s(2j+1)\}.
\]
Put \(h(j)=\max\{g(2j),g(2j+1)\}\). We will append a common finite suffix \(v\) to every \(z\in Z\), while increasing the shared bound \(h\).

List the members of \(Z\). When handling \(z\), choose
\[
(w_z,f_z)\in D,\qquad (w_z,f_z)\leq (z^\frown v,h).
\]
Replace \(v\) by the suffix of \(w_z\) after coordinate \(N\), and increase \(h\) to \(\max(h,f_z)\). This extends the current common suffix. Every later appended entry is at least the then-current shared bound. Thus later stages preserve membership in the conditions chosen at earlier stages.

After the finite list is exhausted, extend the source stem by putting the same entry \(v(j)\) in both coordinates of each new pair. Raise the source bound, pointwise and without lowering its old values, so that both coordinates of pair \(j\) are at least the final \(h(j)\). This is a valid strengthening of the source condition.

Every selected branch now extends some initial \(z\) followed by the common suffix. For the stage when \(z\) was handled, it extends \(w_z\). The subsequent finite suffix and the remaining tail both respect \(f_z\). Hence the branch lies in \([w_z,f_z]\).

We have shown that the source conditions with such a finite witness form a dense subset of \(\mathbb H^V\). Genericity of \(a\) supplies a witness for every ground \(D\). The resulting statement about all selected branches uses only the fixed pair entries and pointwise inequalities, so it remains true for branches in outer models. The filter determined by any such branch meets each ground dense open set and is therefore generic. \(\square\)

**Corollary.** For every \(\mathbb H^V\)-name \(\dot f\) for a member of \(\omega^\omega\), there is \(F\in V[a]\cap\omega^\omega\) such that
\[
\dot f[G_x] (n)\leq F(n)
\quad\text{for every }n<\omega\text{ and every }x\in K_a,
\]
including selected branches in further extensions.

**Proof.** For each \(n\), apply the proposition to the dense open set of conditions deciding \(\dot f(n)\). The finite witness family gives only finitely many decided values. Their maximum is a bound for that coordinate. Choose the witness families in \(V[a]\), using a fixed ground well-order of the possible witnesses, and assemble these maxima into \(F\). \(\square\)

In particular, every real in \(V[r]\) is bounded by some real in \(V[a]\), although these models need not be nested. The terminal real \(b\), being Hechler over \(V[a]\), therefore eventually dominates every function in \(V[r]\). The same statements hold for the complementary selector \(u\).

This does not say that one real in \(V[a]\) dominates all of \(V[r]\). The bounding real depends on the ground name. It also does not prove that \(b\) is Hechler generic over \(V[r]\); domination and Hechler genericity are different assertions.

## Checks of the original selector arguments

The global-intersection proof uses two valid facts. Finite coordinate value permutations act on the ordinary Hechler completion, and either fresh terminal parity can be imposed over every compatible early condition. Pasting the permutation only on the branch where its early coordinate is unselected therefore fixes \(S\). The homogeneity argument gives \(S\cap\operatorname{RO}(\mathbb H_a)=\{0,1\}\).

The local-atomicity argument has the needed stronger hypothesis. In its equation 7.1, the automorphisms preserve the chosen early condition because their finite supports lie above its coordinate lower bound. After extending its stem to the stated even cutoff, their tail action is weakly homogeneous on the remaining cone. Thus the proof does not infer local atomicity merely from the global intersection.

The selector's gap-filling calculation is valid as stated. Both possible selected entries eventually dominate each fixed ground function, and the full terminal real dominates the preterminal upper bound used in the sandwich inequality. This fills the old terminal gap under the earlier analysis’s scale hypothesis. It does not produce a new obstruction over \(V[b,r]\).

## A published constraint and its scope

Brendle, Judah and Shelah, [Combinatorial properties of Hechler forcing](https://arxiv.org/pdf/math/9211202), Theorem 2.1 on printed page 6, gives the almost-disjoint-family agreement property used in the earlier analysis. The ordinary-Hechler extension is explicitly discussed at the end of Section 1, printed page 5. Applying it over the preterminal model to an uncountable ground almost-disjoint family shows that the full extension has no real eventually different from every real of \(V[b]\). Hence \(T/S\) adds neither an eventually different real nor a dominating real over \(V[b,r]\). These conclusions do not decide bounding or Knaster.

## Routes that remain unproved

The parity decomposition gives
\[
T\simeq (\mathbb H_a*\mathbb H_c^{V[a]})\times\mathbb C_e,
\qquad b=2c+e.
\]
Reordering the old product permits selection-dependent swaps of the paired early coordinates. Nevertheless, replacing \(\mathbb H_c^{V[a]}\) by the full Hechler forcing over a reordered model requires a separate proof. The uniform bounding corollary above helps with bounds from one selected real, but does not establish preservation of all dense sets or the claimed full forcing equivalence.

The known old-terminal gap has already been filled in \(S\). Reusing that same gap cannot prove \(T/S\) non-Knaster. Nor can the nowhere-Knaster status of a larger envelope's remaining quotient be pulled backward through an arbitrary intermediate quotient.

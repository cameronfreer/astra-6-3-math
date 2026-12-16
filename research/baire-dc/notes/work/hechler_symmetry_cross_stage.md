# Hechler symmetries and cross-stage quotient obstructions

17 October 2026

This note tests two extensions of the verified Cohen-symmetry proof. Both tests have concrete negative answers. Neither answer is a counterexample to the desired Knaster quotient property for a complete Cohen factor.

1. A large group of genuine Hechler symmetries fixing a Cohen factor does not imply that the Cohen factor is independent of the Hechler factor.
2. Even a countable increasing family of complete sweet terminal envelopes can have a nonregular union in the full terminal extension. Passing to Cohen quotients does not fix that defect.

These are new deductions from the stated presentations. They have this researcher’s proof check only.

## 1. A genuine Hechler symmetry group

Use the following forcing presentation \(\mathbb H_{\rm cof}\). A condition is \((s,A)\), where \(s\) is a finite partial function from \(\omega\) to \(\omega\), and \(A=(A_n:n<\omega)\) is a sequence of cofinite subsets of \(\omega\). The set of potential generic reals described by the condition is

\[
[s,A]=\{x\in\omega^\omega:s\subseteq x\text{ and }
             x(n)\in A_n\text{ for }n\notin\operatorname{dom}(s)\}.
\]

One may normalize \(A_n=\omega\) on the stem domain. Stronger conditions extend the stem, choose its new entries from the old allowed sets, and shrink the allowed sets at still unassigned coordinates. This is forcing equivalent to ordinary Hechler forcing. To find a standard Hechler condition below \((s,A)\), fill the finitely many holes below \(\max\operatorname{dom}(s)+1\), and at every later coordinate choose a final segment contained in \(A_n\). Standard finite-initial-segment, lower-bound conditions are therefore dense.

For every sequence \(\pi=(\pi_n:n<\omega)\) of permutations of \(\omega\),

\[
s(n)\longmapsto\pi_n(s(n)),\qquad
A_n\longmapsto\pi_n[A_n]
\tag{1}
\]

is an exact automorphism of this presentation. It sends the generic real \(x\) to \(n\mapsto\pi_n(x(n))\). Every permutation of the coordinate set \(\omega\) also gives an exact automorphism by relabelling both the stem and the allowed sets.

These are automorphisms of the forcing and its Boolean completion, not merely maps preserving eventual domination. In an iteration they lift through later full Hechler steps by transporting names for bounds. Such a lift fixes each later canonical Hechler real, because its finite stems are left unchanged. At finite-support limits the coherent stage automorphisms act on the union and extend to its completion.

## 2. The Hechler replacement for the Cohen symmetry lemma is false

**Proposition 1.** Let

\[
B=\operatorname{RO}(\mathbb C_c*\mathbb H_b^{V[c]}).
\]

The following all hold.

- \(B\) is ccc and Knaster.
- Its canonical old terminal factor is a complete copy of \(\operatorname{RO}(\mathbb H^V)\).
- Every ground symmetry in (1), and every ground coordinate permutation, extends to an automorphism of \(B\) fixing the entire \(c\)-factor pointwise.
- Nevertheless \(c\) is not Cohen over \(V[b]\).

**Proof.** The first assertion follows from two-step Knaster preservation. The old terminal embedding is complete by the usual old/full Hechler antichain preservation. The symmetries act on full \(\mathbb H_{\rm cof}^{V[c]}\) using their ground permutation parameters, and act identically on the initial Cohen forcing. They restrict to the indicated ground Hechler automorphisms.

For the last assertion, let

\[
G=\{z\in2^\omega:z\text{ has infinitely many entries equal to }1\}.
\]

It is a ground comeager \(G_\delta\) subset of Cantor space. Map \(z\in G\) to the sequence \(\varphi(z)\) of lengths of its successive blocks of zeros before the successive ones. This is a ground homeomorphism \(\varphi:G\to\omega^\omega\).

Since \(c\) is Cohen, \(c\in G\). Since \(b\) is full Hechler over \(V[c]\),

\[
\varphi(c)\leq^*b.
\]

In \(V[b]\), the set

\[
M_b=(2^\omega\setminus G)\cup
       \{z\in G:\varphi(z)\leq^*b\}
\tag{2}
\]

is Borel and meager. Indeed, the first part is countable. In Baire space each set \(\{y:(\forall n\geq k)\ y(n)\leq b(n)\}\) is closed nowhere dense. Its inverse image is nowhere dense in the dense subspace \(G\), and its closure in Cantor space is nowhere dense. For a direct cylinder check, extend any finite binary string to start a zero block of index \(n\geq k\), then specify more than \(b(n)\) zeros and a following one. The resulting cylinder avoids that closure.

Thus (2) is a meager set coded in \(V[b]\) containing \(c\). So \(c\) is not Cohen over \(V[b]\). \(\square\)

All positive ground Hechler conditions and positive Cohen conditions are compatible in \(B\). The failure is therefore failure of product genericity, even though the rectangles have full support. The symmetries alone do not fix it.

This counterexample uses no CH. It applies directly to an attempted replacement of a remaining Cohen block by a later Hechler block that fixes the target Cohen factor. That Hechler real can already code a meager cover of the target factor.

It also identifies why the old-point category argument cannot be transferred wholesale to a Hechler extension. A dominating real \(b\) yields the meager set \(M_b\) containing every ground binary real. Old Cantor space is not contained in a ground meager set. Therefore the ground-point covering Lemma 1 from the Cohen-symmetry note fails for a Hechler extension.

There is no failure of the requested quotient conclusion in this example: \(B/\mathbb C_c\) is full Hechler and is Knaster. What fails is the proposed independence mechanism.

## 3. A countable terminal-envelope union is nonregular

Let \(P_\omega\) be the full finite-support iteration of ordinary Hechler forcings with canonical reals \(a_0,a_1,\ldots\). Put

\[
B_\omega=\operatorname{RO}(P_\omega*\mathbb H_b^{V[P_\omega]}).
\]

For \(n<\omega\), let \(T_n\) be the natural image of \(P_n*\mathbb H_b^{V[P_n]}\) in the terminal forcing. Use a common presentation, identifying the canonical names along the natural inclusions. These inclusions are complete, by old/full Hechler preservation over the intervening iteration. Every \(T_n\) has a sweet presentation.

Set

\[
U=\bigcup_{n<\omega}T_n,
\qquad f(n)=a_n(0).
\tag{3}
\]

**Proposition 2.** The natural inclusion \(U\to B_\omega^+\) is not regular.

**Proof.** Let \(D\) be the set of \(U\)-conditions whose finite stems explicitly witness

\[
(\exists n)\ b(n)<a_n(0)
\tag{4}
\]

These witnesses force (4) also in the full ambient algebra \(B_\omega\). The set \(D\) is dense in \(U\). Given a condition from \(T_N\), first strengthen its early part to decide its terminal finite stem, and choose \(n\geq N\) beyond that stem. Strengthen its \(P_N\)-part to decide the finitely many old terminal bounds needed to extend the terminal stem through coordinate \(n\). Choose such an extended terminal stem, with \(b(n)=k\). Then add the condition \(a_n(0)>k\) at the fresh early coordinate \(n\). This produces a condition of \(T_{n+1}\) below the original condition and explicitly witnesses (4). The early bound names used by the old condition depend only on \(P_N\), so this last choice does not invalidate the extension.

The same argument works with \(n\) required to exceed any prescribed cutoff. Thus \(U\) forces infinitely many failures of \(b(n)\geq a_n(0)\).

The poset \(U\) is ccc: an uncountable set of its conditions has an uncountable subset in one \(T_n\). Choose in the ground model a maximal antichain \(A\subseteq D\). Since \(D\) is dense, this antichain is maximal in \(U\). It is countable. Here \(D\) is the set of explicit finite witnesses, not the set of all conditions that force the existential statement only in the completion of \(U\).

In the full terminal iteration the legitimate condition

\[
q=(1_{P_\omega},(\varnothing,\dot f+1))
\tag{5}
\]

forces \(b(n)>a_n(0)\) for every \(n\). Hence it is incompatible with every member of \(A\). The antichain is maximal in \(U\) and not predense in \(B_\omega\), proving nonregularity. \(\square\)

The finite-coordinate inequalities used here have the same Boolean interpretation in every envelope containing the relevant coordinate. Thus (4) is an actual incompatibility certificate, not a statement inferred from unverified name transport.

## 4. The same failure after a complete Cohen factor

Let \(C\) be the standard Cohen factor generated by the parity of \(b\). It lies completely in \(T_0\), and hence in every \(T_n\), in \(\operatorname{RO}(U)\), and in \(B_\omega\).

Every finite parity pattern is compatible with (5): decide the finitely many values of \(f\) concerned and choose sufficiently large values with the requested parities. Consequently

\[
\pi_C^{B_\omega}(q)=1_C.
\tag{6}
\]

In a \(C\)-extension, the surviving members of \(A\) are a maximal antichain of the quotient \(\operatorname{RO}(U)/G_C\). Each is still incompatible with \(q\), which survives in \(B_\omega/G_C\) by (6). Therefore

\[
C\Vdash U/G_C\longrightarrow B_\omega/G_C
       \text{ is not regular}.
\tag{7}
\]

This is failure on the whole Cohen base, not just on an unspecified positive cone.

Each individual envelope quotient \(T_n/G_C\) is topologically sweet by the sweet Cohen-quotient theorem, and its embedding in the full quotient is complete. The natural union still fails (7). Even if one found coherent sweetness topologies on all these quotient presentations, their union and its completion would describe \(\operatorname{RO}(U)/G_C\), not the full terminal quotient. A separate regularity theorem would still be required, and (7) disproves that theorem for these canonical envelopes.

The full algebra in this example is a countable Hechler iteration of length \(\omega+1\), so its Cohen quotient is itself covered by the established positive countable-block theorem. The example obstructs this attempted proof route, rather than the quotient conclusion.

## Research consequence

Natural Hechler symmetries genuinely lift through long full iterations, but they do not yield the category independence that makes the finite Cohen-reservoir argument work. The explicit diagonal bound (3) also prevents treating coherent countable terminal envelopes as the actual full terminal iteration, including after a Cohen quotient.

A positive proof at \(P_{\omega_1+1}\) must supply another mechanism: direct control of mixed-factor compatibility, or a new complete capturing construction that already includes bounds depending on unboundedly many earlier coordinates of each countable fragment. Merely extending the group action or gluing the existing envelope topologies does not supply that mechanism.

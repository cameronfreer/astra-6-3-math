# The information carried by a forcing presentation in a deep ground

Assume \(V=\mathrm{HOD}_p\) for a set \(p\subseteq\mu\), where \(\mu\) is an infinite ordinal. Throughout this note \(\mathrm{HOD}_z\) uses \(z\) as one predicate or parameter. Put \(\nu=(2^{|\mu|})^V\) and \(\lambda=(\nu^+)^V\). All grounds and presentations are for set forcing. A ground is self-HOD if it internally satisfies \(V=\mathrm{HOD}\).

## Compression of the name

Suppose \(V=D[J]\) by a forcing with ordinal domain \(\gamma\) and order relation \(R\in D\). Then some \(\beta<\lambda\) and \(r\in D\), \(r\subseteq\beta\), satisfy

\[
D=\mathrm{HOD}_{R,r}^{D}.
\]

There is no bound on \(\gamma\). In particular, the bound on the extra parameter does not depend on the density of the forcing.

**Proof.** In \(D\), use a nice name for \(p\), coded by a relation \(t\subseteq\mu\times\gamma\). For any such relation \(s\), let \(\dot x_s\) be the name whose interpretation consists of the \(\xi<\mu\) for which some \(i\in J\) satisfies \((\xi,i)\in s\). Thus \(\dot x_t^J=p\).

First, \(D=\mathrm{HOD}_{R,t}^D\). For each \(z\in D\) choose an ordinal tuple and formula defining \(z\) from \(p\) in \(V\). A condition \(i\in J\) forces that \(\check z\) is the unique object defined by this formula using \(\dot x_t\) and those ordinals. Over \(D\), the forcing relation defines \(z\) from \(R,t\), the original ordinals and the ordinal \(i\).

Now apply the same hypothesis to the **code \(t\)** itself. Fix a formula \(\varphi\), ordinal parameters \(\vec\alpha\) and \(q\in J\) such that

\[
q\Vdash \check t\text{ is the unique }u\text{ satisfying }
    \varphi(u,\dot x_t,\check{\vec\alpha}).
\]

In \(D\) form the set \(X\) of all relations \(s\subseteq\mu\times\gamma\) for which this displayed forcing assertion holds with \(s\) in place of \(t\) in both places. Then \(X\) is OD from \(R\) in \(D\), and \(t\in X\). The same actual \(J\) contains \(q\) for every test. Hence in \(V\) the map \(s\mapsto\dot x_s^J\) is injective on \(X\). In particular \(|X|^V\leq\nu\).

Fix the lexicographic well-order of \(\mu\times\gamma\). For each pair of distinct members of \(X\), take the least coordinate where they differ. The set \(S\) of these coordinates is OD from \(R\) in \(D\) and has \(V\)-size at most \(\nu\). Its order type \(\beta\) is absolute and \(<\lambda\). Code \(t\cap S\) by \(r\subseteq\beta\) via the increasing enumeration of \(S\) in \(D\). There is a unique member of \(X\) with that restriction. This recovers \(t\) in \(D\) from \(R,r\) and ordinals, proving the assertion. This includes the singleton case \(S=\varnothing\).

## Every presentation in a sufficiently deep ground

Let \(\mathbb M\) be the mantle. Given any ground \(W\), there is a ground \(K\subseteq W\) such that for **every** ground \(D\subseteq K\) of \(V\) and **every** ordinal presentation \(R\) of \(V\) over \(D\),

\[
D=\mathrm{HOD}_{R}^{D}.
\]

Indeed, for each set in \(V_\lambda^V\setminus\mathbb M\) select a ground omitting it. Uniform ground definability and Collection give a set of parameters for these grounds. Downward set-directedness gives \(K\) below all of them and \(W\). Now \(V_\lambda^D=V_\lambda^{\mathbb M}\). In the forceable case \(\mathrm{HOD}^D\) is a ground of \(D\) and thus of \(V\), so \(\mathbb M\subseteq\mathrm{HOD}^D\). The code \(r\) above has rank \(<\lambda\), hence is OD in \(D\). Eliminate it.

In particular, among these deep grounds \(D\) the following are equivalent.

1. \(D\) is self-HOD.
2. There is an ordinal presentation of \(V\) over \(D\) whose order is OD in \(D\).
3. There is a forcing in \(\mathrm{HOD}^D\) presenting \(V\) over \(D\).

For (3) use the well-order in \(\mathrm{HOD}^D\) to get (2). All displayed presentations concern the actual extension. The equivalence yields the same equivalence for downward cofinal families. If an ordinal presentation is in an OD family of ordinal relations on a fixed domain having \(V\)-size at most \(\nu\), the same separating-coordinate argument makes that presentation OD in these deep grounds.

For an arbitrary larger fixed bound on that family size, enlarge the cutoff accordingly. Merely having an OD collection of possible forcings, without a size bound or an OD choice of the actual order, does not justify (2).

## A consequence for the two Boolean factors

Let \(D\) be this deep and let \(E\subseteq\mathrm{HOD}^D\) be a ground of \(D\), for instance \(E=\mathrm{HOD}^D\). Write \(D=E[H]\) by a complete Boolean algebra \(A\in E\). Let \(\dot R\in E\) be an \(A\)-name for the ordinal order of a presentation of \(V\) over \(D\).

Since \(D=\mathrm{HOD}_R^D\), some \(a\in H\) forces that the canonical generic filter is uniquely defined from \(\dot R\) and ordinals. Thus the subgroup of automorphisms of \(A\restriction a\) fixing the restricted name \(\dot R\) up to forced equality is trivial. More explicitly, if an automorphism fixes the Boolean values of all bits of \(\dot R\) below \(a\), it forces the generic and its image to be equal below \(a\), by uniqueness. A nonzero part of the symmetric difference of a moved Boolean element and its image contradicts this equality. We can shrink \(a\) first so it forces the given domain of \(R\).

The conclusion concerns ordinal definitions **in \(D\)**. Such definitions can change in an intermediate model containing \(R\). In particular, the subgroup argument gives relative rigidity and leaves open the possibility of a proper intermediate extension obtained by adjoining the bits of \(R\) to \(E\). See the [Suslin tree example](strategy5-subalgebra-versus-quotient-symmetry-2026-11-27.md) for the general distinction between definability from a parameter and generation by that parameter.

## Inputs and remaining problem

The dichotomy and the ground property of \(\mathrm{HOD}^D\) are [Hamkins and Yao, Theorem 7](https://arxiv.org/html/2611.19573v1). See [Fuchs and Schindler, Theorems 2.1 and 2.4](https://www.math.csi.cuny.edu/~fuchs/InnerModelTheoreticGeology.pdf) for Vopěnka forcing and cofinal collapse grounds, [Fuchs, Hamkins and Reitz, Theorem 12](https://arxiv.org/pdf/1107.4776) for ground parameters and [Usuba](https://arxiv.org/abs/1707.05132) for downward set-directedness.

For a positive answer it suffices to find cofinally many grounds having an OD ordinal presentation of the forcing back to \(V\). For a counterexample every ordinal presentation out of every sufficiently deep ground must itself carry that ground's full definability parameter. The rank argument gives this necessary constraint, with no existence assertion in either direction.

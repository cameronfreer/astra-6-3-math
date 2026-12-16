# Rigid initial factors and density at a limit of subalgebras

11 December 2026. Working note on the positive direction. The criterion below is equivalent to the desired conclusion. The estimates give sufficient hypotheses for using it. I do not know that every forceable case satisfies those hypotheses.

## 1. Which factor has to be small?

Write \(V=\mathrm{HOD}_p\) for a set of ordinals \(p\), using a single parameter. This is equivalent to set-forceability of \(V=\mathrm{HOD}\) by [Hamkins and Yao, Theorem 7](https://arxiv.org/html/2611.19573v1). A self-HOD ground \(D\) is one satisfying \(D=\mathrm{HOD}^D\).

For each infinite cardinal \(\theta\) of \(V\), let

\[
K_\theta=\mathrm{HOD}^{V[g]},\qquad
g\subseteq\operatorname{Coll}(\omega,\theta)
\]

be computed after the finite-function collapse of \(\theta\) to countable. The forcing is ordinal definable and weakly homogeneous, so this is a well-defined class of \(V\) independent of the generic. One may first identify all its sets of ordinals by Boolean values, then recover arbitrary hereditarily OD objects from well-founded relation codes. By [Fuchs and Schindler, proof of Lemma 2.2 and Theorem 2.4](https://www.math.csi.cuny.edu/~fuchs/InnerModelTheoreticGeology.pdf), \(K_\theta\) is a set ground in this situation. Equivalently, the Vopěnka argument makes it a ground of \(V[g]\), and \(V\) is intermediate.

If \(V=D[J]\) by a forcing of size at most \(\theta\) measured **in \(D\)**, then

\[
K_\theta\subseteq\mathrm{HOD}^{D}.
\tag{1}
\]

Indeed the presentation followed by the collapse is forcing equivalent over \(D\) to the collapse alone. The finite-function collapse uses the same ordinal in both universes, and \(\theta\) is still a cardinal in \(D\). For uncountable \(\theta\) the iteration has a dense subset of size at most \(\theta\) and collapses \(\theta\) to countable on every cone. For \(\theta=\omega\) it has a countable dense set and is atomless. Now apply homogeneity over \(D\). Bounding the size of the presentation only in \(V\) would not justify this use of (1).

Fix \(K=K_\theta\), a complete Boolean algebra \(B\) in \(K\), and a \(K\)-generic \(G\) with \(V=K[G]\). Any ground \(D\) satisfying the hypothesis of (1) has the form \(K[H]\) for \(H=G\cap A\) and a complete subalgebra \(A\subseteq B\) in \(K\), by the intermediate model theorem. See [Fuchs, Hamkins and Reitz, Fact 11 and Theorem 12](https://arxiv.org/pdf/1107.4776) for intermediate models and uniform ground definability.

## 2. Relative computation of HOD

In this section only assume \(D=K[H]\), \(H\) generic over \(K\) for \(A\), and \(K\subseteq\mathrm{HOD}^{D}\). Let

\[
F=\operatorname{Fix}^{K}(A)
=\{x\in A:\forall \sigma\in\operatorname{Aut}^{K}(A)\ \sigma x=x\}.
\]

This is a complete subalgebra as computed in \(K\). Then

\[
\mathrm{HOD}^{D}=K[H\cap F].
\tag{2}
\]

**Proof.** A subset of an ordinal defined in \(D\) from ordinals has its membership values in \(F\), by invariance of the forcing relation. These Boolean values recover the set from \(H\cap F\). This suffices by the usual coding of hereditarily OD sets by OD sets of ordinals.

For the other inclusion, ground definability gives a parameter \(r\in K\) defining \(K\) in \(D\). Here \(r\) is OD in \(D\) by assumption. Thus in \(D\) we can define, from OD data, the collection of all \(K\)-generic filters \(H'\subseteq A\) such that \(K[H']=D\). The equality is first order by quantification over names. Any two such filters are conjugate by an automorphism in \(K\). To see this, the common extension theorem gives an isomorphism in \(K\) matching their generic filters on suitable cones, as in [Hamkins, Theorem 1](https://jdh.hamkins.org/common-forcing-extension-via-different-forcing-notions/). For distinct filters shrink the cones further to lie on opposite sides of some element of \(A\) where the filters differ. Swap the disjoint cones by this isomorphism and its inverse, fixing the complement. Thus all these filters have the same trace on \(F\). This trace is OD in \(D\) and belongs to its HOD since its elements belong to \(K\). Evaluating names gives (2).

The quotient over \(F\) is weakly homogeneous. Indeed the least upper projection is

\[
\pi_F(x)=\bigvee_{\sigma\in\operatorname{Aut}^K(A)}\sigma x.
\]

If \(x,y\) survive the quotient, then \(\pi_F(x)\wedge\pi_F(y)=\bigvee_\sigma\pi_F(\sigma x\wedge y)\) belongs to the generic trace, so some old \(\sigma\) sends \(x\) to a condition compatible with \(y\) in the quotient.

**Rigid-cone criterion.** Under the same assumptions, \(D\) is self-HOD if and only if \(H\) meets a cone \(A\restriction a\) rigid in \(K\). If \(D\) is self-HOD, some \(a\in H\) forces a fixed unique ordinal definition of the canonical generic. Any automorphism of that cone would preserve the definition. A moved Boolean value would give a nonzero condition forcing different answers for membership in the generic and its image. Conversely, if the cone is rigid then \(H\) is the unique filter in the collection above that contains \(a\), by the disjoint-cone argument applied inside the rigid cone. This makes \(H\) OD in \(D\) and gives the result.

Consequently the original conclusion for \(V\) is equivalent to the existence of some \(\theta\) and some complete \(A\subseteq B\) in the corresponding presentation above with both properties below.

1. \(G\cap A\) meets a rigid cone of \(A\) over \(K_\theta\).
2. The remaining quotient to \(V\), over \(D=K_\theta[G\cap A]\), has a cone in the actual generic of density at most \(\theta\) in \(D\).

In the forward direction choose \(\theta\) large enough for a presentation of \(V\) over the given self-HOD ground. The common extension theorem transfers the density bound to a cone of the quotient. Conversely the second condition gives (1), and the first now applies. There is no size bound on the initial algebra \(A\) in this criterion.

## 3. Iterating the fixed algebra

In \(K\), put \(A_0=B\), \(A_{\alpha+1}=\operatorname{Fix}^{K}(A_\alpha)\) and \(A_\delta=\bigcap_{\alpha<\delta}A_\alpha\) at limits. This iteration reaches a rigid algebra at a set stage because each strict successor discards a different element of \(B\). Write \(D_\alpha=K[G\cap A_\alpha]\). Whenever the remaining quotient at stage \(\alpha\) has a cone of density at most \(\theta\) in the actual generic, (1) and (2) give

\[
D_{\alpha+1}=\mathrm{HOD}^{D_\alpha}.
\]

At a limit there is no general identification of \(D_\delta\) with the intersection of the preceding models. Even for the rigid endpoint one still needs (1) or another proof that \(K\subseteq\mathrm{HOD}^{D_\delta}\). The next estimates isolate a difficulty at limits.

### A common collapse ground survives a uniformly bounded limit

Assume again \(V=\mathrm{HOD}_p\). Suppose \(\langle A_i:i<\eta\rangle\in K\) is a decreasing sequence of complete subalgebras of \(B\) for a nonzero limit ordinal \(\eta\). Put \(C=\bigcap_i A_i\), \(E=K[G\cap C]\), and \(D_i=K[G\cap A_i]\). Let \(\nu\) be an infinite cardinal of \(V\). If each \(D_i\) has a presentation of \(V\) of size at most \(\nu\) internally, then

\[
K_\nu\subseteq E.
\]

No distributivity assumption is needed. The reason is that the definition of a given subset of ordinals in the common collapse HOD can be chosen uniformly in these models.

**Proof.** Fix \(x\subseteq\alpha\) in \(K_\nu\). Choose a formula \(\varphi\) with fixed ordinal parameters defining membership in \(x\) in the collapse extension of \(V\). By absorption, the same extension is a collapse extension of each \(D_i\). By homogeneity, for each \(\xi<\alpha\) and every \(i\) the statement that the top collapse condition forces \(\varphi(\xi)\) holds in \(D_i\) exactly when \(\xi\in x\).

In \(K\), let \(a_i(\xi)\in A_i\) be the Boolean value, for the \(A_i\)-forcing, of the assertion that the top collapse condition forces \(\varphi(\xi)\). The entire array is in \(K\) by definability of forcing. Form

\[
c(\xi)=\bigwedge_{k<\eta}\bigvee_{k\le i<\eta}a_i(\xi).
\]

This belongs to every \(A_j\) by discarding a bounded initial segment. For each \(\xi\), all \(a_i(\xi)\) are in the actual \(G\), or all are outside it. Genericity for these old families gives \(c(\xi)\in G\) exactly in the first case. Thus \(x\in E\). Arbitrary elements follow by ordinal codes.

Let \(f(\nu)\) denote the least size in \(K_\nu\) of a forcing presenting \(V\) over \(K_\nu\). Then the inclusion implies that \(V\) has a presentation over \(E\) of size at most \(|f(\nu)|^E\), by factoring the given forcing over its intermediate model. In particular a **single** \(\nu\) with \(f(\nu)\le\theta\) controls this limit for use in §2. The case of a sequence of bounds increasing to \(\theta\) is different, as shown in §6.

## 4. A conditional density bound and an unconditional chain condition

Work with arbitrary \(V=K[G]\) by \(B\). Let \(\langle A_i:i<\eta\rangle\in K\) be decreasing complete subalgebras of \(B\), where \(\eta\) is infinite regular in \(K\). For other limit lengths take a cofinal subsequence in \(K\). Write \(C=\bigcap_i A_i\), \(G_i=G\cap A_i\), \(G_C=G\cap C\), \(D_i=K[G_i]\), and \(E=K[G_C]\). Use \(\pi_i,\pi_C\) for least upper projections and \(Q_i,Q_C\) for the quotient Boolean algebras before completion. Positive elements of these quotients have representatives in \(B\). In particular \([b]_i>0\) if and only if \(\pi_i(b)\in G_i\).

Let \(\nu\) be an infinite cardinal of \(K\). Assume each \(Q_i\) has, in \(D_i\), a cone belonging to the actual quotient generic of density at most \(|\nu|^{D_i}\). Suppose also that every map \(\eta\to\mathrm{Ord}\) in \(V\) has a restriction to a cofinal subset of \(\eta\) that belongs to \(K\). Then \(Q_C\) has a cone belonging to the actual generic of density at most

\[
\left|(\nu^\eta)^K\right|^E .
\tag{3}
\]

If each **whole** quotient has the indicated bound in \(D_i\), it suffices to assume the cofinal restriction property for maps \(\eta\to\nu\).

**Proof.** Take \(b_i\in G\) representing the specified small cones. By a well-order of \(B\) in \(K\) and the cofinal restriction hypothesis we can make this a sequence in \(K\) on a cofinal index set \(I\in K\). For whole quotients take \(b_i=1\) and \(I=\eta\). The order type of \(I\) is \(\eta\) in \(K\).

For \(i\in I\), choose in \(K\) an \(A_i\)-name for a \(\nu\)-sequence of representatives from \(B\) dense below \([b_i]_i\), whenever that cone is positive and has the stated bound, with arbitrary default values otherwise. This uses the maximum principle and choice in \(K\). A dense set in the completion can first be refined to representatives. Mix each named representative over a deciding antichain in \(A_i\), obtaining \(d_{i,\xi}\in B\) for \(\xi<\nu\). Explicitly, for a deciding partition \(\{a_j:j\in J\}\) with values \(t_j\) take \(\bigvee_j(a_j\wedge t_j)\). In the quotient this equals the selected representative. The entire array belongs to \(K\).

For \(p\in G\), genericity and density give \(\xi_i<\nu\) with \(d_{i,\xi_i}\in G\) and

\[
a_i=\neg\pi_i(d_{i,\xi_i}\wedge\neg p)\in G_i.
\]

Indeed the quotient generic contains both \([b_i]_i\) and \([p]_i\), so it meets the given dense family below their meet. Restrict the choice of indices to a cofinal \(J\subseteq I\) on which the function belongs to \(K\), using the increasing enumeration of \(I\). Now in \(K\) form

\[
d=\bigwedge_{i\in J} d_{i,\xi_i},\qquad
c=\bigwedge_{k<\eta}\ \bigvee_{\substack{i\in J\\i\ge k}}a_i .
\]

Both are in \(G\), since a generic ultrafilter preserves meets of old families all of whose members lie in it. Also \(c\in C\) because the expression can be evaluated on every tail. We have \(c\wedge d\le p\), hence \([d]_C\le[p]_C\).

The possible \(d\)'s form a fixed set in \(K\) of size at most \((\nu^\eta)^K\), by using one extra symbol for a missing index. In \(E\), every condition of the actual quotient generic has a refinement in both the generic and the family of positive images of these \(d\)'s. By the truth lemma a condition in the actual generic forces this statement for the canonical generic. The family is dense below that condition, since a further condition with no refinement there would force failure. This proves (3).

The cofinal restriction property holds in particular if \(V/K\) adds no \(\eta\)-sequences of ordinals. In the application to \(K_\theta\), (3) suffices for (1) when the displayed bound in \(E\) is at most \(\theta\).

**Chain condition for whole quotients.** Even without the cofinal restriction property, if every whole \(Q_i\) has the indicated density, each antichain of \(Q_C\) in \(E\) has size in \(V\) at most \(|\eta|^V\cdot|\nu|^V\). Indeed

\[
\pi_C(b)=\bigvee_{i<\eta}\pi_i(b)
\]

because this increasing join can be taken on every tail. For each old representative \(b\) in an antichain of positive quotient elements, \(\pi_C(b)\in G\). Thus \(\pi_i(b)\in G_i\) for some \(i\), by genericity for this old join. At a fixed \(i\), the representatives that survive form an incompatible family in \(Q_i\), since an element killed over \(C\) stays zero over \(A_i\). Choose representatives in \(E\) so this family belongs to \(D_i\), and apply the whole quotient bound there. Taking the union in \(V\) proves the assertion. This estimate is on antichain size, not on density.

## 5. A limit jump for general descending subalgebras

The small-cone hypothesis alone cannot bound limit density for arbitrary descending chains, even with a uniform bound for whole quotients. Work over \(K=L\), choose \(\kappa>2^{\aleph_0}\), and put

\[
\Gamma=\bigoplus_{n<\omega}\mathbb Z/2,\qquad
\Gamma_n=\bigoplus_{j<n}\mathbb Z/2,\qquad
B=\mathrm{RO}\bigl(\operatorname{Fn}(\kappa\times\Gamma,2,{<}\omega)\bigr).
\]

Translate the second coordinate simultaneously in all rows. Set \(A_n=\operatorname{Fix}_{\Gamma_n}(B)\). For each \(n\), conditions \(d\) whose \(\Gamma_n\)-translates are pairwise disjoint are dense. Extend a finite condition on a fresh row by marking the identity of \(\Gamma_n\) with \(1\) and every other element with \(0\). For \(x\le d\),

\[
d\wedge\pi_n(x)=x,\qquad \pi_n(x)=\bigvee_{\gamma\in\Gamma_n}\gamma x.
\]

For such \(d\in G\) its translates cover \(1\) modulo \(G_n\), since \(\pi_n(d)\in G_n\). Each translate is an atom in the quotient by the displayed identity. Thus the whole quotient has density at most \(2^n\), and \(K[G_n]=K[G]\).

On the other hand \(\bigcap_n A_n=\{0,1\}\). Any two finite conditions can be made compatible by translating the finite support of one off that of the other. The limit quotient is \(B\), of density \(\kappa\) on every cone. The lower bound follows by refining any dense family below a basic condition to basic conditions and observing that it must mention every fresh coordinate.

One can make the models strictly decrease by adjoining a separate countable product of Cohen reals with finite supports. At stage \(n\) keep the \(\Gamma_n\)-invariants on the large factor and only the Cohen reals of index at least \(n\) on the second factor. Equivalently take invariants of the translations together with all finite bit flips on the removed reals. The fixed algebra for the bit flips is the algebra of the remaining factors by weak homogeneity on those removed. The quotient at stage \(n\) is now the finite atomic quotient together with at most \(n\) Cohen reals, of countable density. The intersection is still trivial, by the combined translations and flips. The models strictly decrease by mutual genericity of the separate Cohen coordinates.

These examples use selected groups. They do not give a counterexample for the iteration of **all** automorphisms in §3. In fact their original Cohen algebra already has trivial full fixed algebra.

## 6. A sharp jump at a strong limit closed under the collapse bounds

The [companion construction](collapse-ground-limit-density-2026-12-11.md) gives a self-HOD \(V\) with a strong limit \(\theta\) of cofinality \(\omega\), \(f(\nu)<\theta\) for every infinite cardinal \(\nu<\theta\), and \(\sup_{\nu<\theta} f(\nu)=\theta\). Yet the intersection of the corresponding \(K_\nu\) is a ground \(E\) whose least presentation size for \(V\) is \((\theta^+)^E\). Thus closure under \(f\) cannot by itself keep the remaining density at most \(\theta\) when the previous bounds are cofinal there. This example uses the canonical collapse grounds, whereas the iteration of §3 in this example is already rigid at the start.

The unresolved point is whether full fixed-algebra descent can always be arranged with sufficiently small remaining quotient at the rigid stage, or whether another construction supplies a rigid initial factor satisfying §2.

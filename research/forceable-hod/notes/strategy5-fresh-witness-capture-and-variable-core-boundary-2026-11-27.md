# Fresh witnesses, ground capture, and variable cores

Date: 2026-11-27. This note audits the proposed passage from a high fresh selector parameter to capture of an old base in all grounds. The fixed-core obstruction in Section 5 is checked here. No counterexample to the original implication is constructed.

The reviewed background used below is that if self-HOD is set-forceable over V, then HOD of D is a SET ground of V for every set ground D of V. This combines the HOD-ground theorem, invariance of forceability through the generic multiverse, and composition of set forcing. We also use strong downward directedness of grounds in Section 7. These are explicit external dependencies, not conclusions of the fresh-set argument.

## 1. The precise small-ground lemma

Let V=W[G], with a dense presentation P in W of size at most delta. Let lambda be an ordinal with cofinality in V greater than delta. Suppose h is a subset of lambda and h intersect alpha belongs to W for every alpha<lambda. Then h belongs to W.

Fix a P-name tau for h. For each alpha choose a condition in G deciding tau intersect alpha to an actual W-set. There are at most delta conditions, while lambda has cofinality greater than delta in V, so one condition p makes such decisions at unboundedly many alpha. In W define

    S_p = {alpha<lambda : p decides tau intersect alpha to a W-set}.

This is a set defined using the forcing relation and is unbounded. The decided values are unique and coherent, so their union is a W-set and p forces tau to be that union. Hence h is in W.

In particular, if lambda is regular in V, delta<lambda, and every bounded initial segment of h lies in L, then every ground W of V with TOTAL forcing density at most delta contains h. All grounds contain L. The result yields L[h] subset W.

The density is measured for the entire forcing from W to V. It cannot be replaced by the size of a final quotient or by the size of a code for the final generic object.

## 2. A high fresh parameter need not capture the old base

Over L take a product-generic pair (a,h) for Cohen forcing at omega and Add(lambda,1) as computed in L, where lambda is an uncountable regular cardinal of L. Let

    M=L[a], D=L[h], V=L[a,h].

The model V preserves regularity of lambda. The parameter h is Add(lambda,1)^L-generic and every bounded initial segment of h is in L. Therefore Section 1 puts h in every sufficiently small ground of V.

Nevertheless D is a countable-forcing ground of V and does not contain a. Thus M is not contained in D. The base M is nonself-HOD, with HOD of M equal to L. The final V is L[p] for a set of ordinals p coding (a,h), and therefore V=HOD(p), so it has the required set-forceability of self-HOD by the reviewed equivalence.

This countertest preserves the high regularity and the stated freshness while satisfying forceability. It shows exactly that freshness forces containment of L[h], not containment of an independent M=L[a]. It does not purport to satisfy every additional selector-algebra requirement.

## 3. What cofinally high witnesses would have to supply

A sufficient capture condition for a fixed inner model M is the following. For every ordinal bound beta there are a regular lambda>beta and a FINITE tuple h_0,...,h_n of subsets of lambda such that every bounded initial segment of each h_j lies in L and

    M subset L[h_0,...,h_n].

Given any ground W, choose beta above its total forcing density. Section 1 puts each h_j in W, so the finite tuple belongs to W and the displayed constructibility inclusion gives M subset W.

The finite tuple is a deliberate sufficient condition. For an infinite externally indexed family, membership of each individual witness in W does not imply that the indexed family belongs to W. A proposed infinite decoder must supply an actual ground-absolute family code or another explicit reconstruction mechanism. Pointwise capture alone is insufficient.

Nor can a single high Cohen witness recover a genuinely new old real: if h is Add(lambda,1)^L-generic with lambda>omega, L[h] has no new reals over L. Thus M=L[a] for a nonconstructible real cannot be contained in L[h]. The same objection applies to finitely many witnesses that are jointly generic for a sufficiently closed product over L. Any proposed correlation-based decoder must provide more than independent high Cohen generics.

## 4. A final set forcing cannot create the cofinal barrier

Suppose V=M[G] by a fixed set forcing of total density delta. If h subset lambda has all bounded initial segments in L, and lambda is regular in V above delta, Section 1 applied to the ground M shows h is ALREADY in M.

Consequently a cofinal family of such fresh-L witnesses in the final universe is already present, individually, in the old base above the size of the final forcing. A final set selector-plus-coder cannot first manufacture this unbounded-rank barrier. The base must already carry that information. If the family also captures M in every ground of V, then M satisfies the Ground Axiom: every ground of M is a ground of V by composition and hence must contain M.

This does not rule out a preceding class construction. It locates the missing obligation in that class construction rather than in the last set quotient.

## 5. The fixed-core obstruction

Assume self-HOD is set-forceable over V. Let M be contained in every ground of V. The same conclusion follows if M is contained in a downward-cofinal family of grounds.

For every ground D, the reviewed HOD-ground theorem makes HOD of D another ground of V. Therefore

    M subset HOD of D.

If, for even ONE actual ground D, a selector or homogeneity argument also gives HOD of D subset M, then M=HOD of D is itself a set ground of V. Apply the same theorem to M. Its HOD is a ground of V and therefore contains M. Since HOD of M is contained in M, equality follows. Thus M is internally self-HOD.

It follows that uniform capture of a fixed NONSELF core cannot coexist with confinement of even one actual ground's HOD to that core. The argument does not assume at the start that M is a ground. It applies also when D=V under the convention allowing the trivial ground.

## 6. The global HOD parameter cannot be captured

Suppose V=HOD(p) and p belongs to the mantle of V. Since HOD of V is a ground under the forceability hypothesis, p belongs to HOD of V. Ordinal definitions using p can therefore be replaced by ordinary ordinal definitions, giving V=HOD.

Hence a nonself V=HOD(p) must have p omitted by some ground. In particular, a family of fresh witnesses that reconstructs this SAME global parameter p in every ground forces selfness. If a fixed captured core M contains p, this already gives a contradiction without any further HOD-confinement assumption.

## 7. What variable cores would have to change

Increasing cores do not automatically escape Section 5. If M_alpha is increasing and each ground contains cofinally many of these cores, then every ground contains their union M_star. If some ground's HOD is contained in one M_beta, then

    M_star subset HOD of D subset M_beta subset M_star,

and Section 5 again makes the resulting model self-HOD.

A genuine alternative must avoid this reduction to one captured core with an exact HOD upper bound. Decreasing tail cores are one possible form. Another is that every ground's HOD has a nonempty residual strictly above the captured intersection, with no stage where the residual disappears. Neither is a construction by itself.

There is a precise rank requirement when the captured intersection is the mantle K. For every ordinal alpha, uniform ground definability and Collection give a set of ground parameters witnessing omission of each x in V_alpha outside K. Strong downward directedness gives one ground D below all those grounds. Thus

    V_alpha intersect D = V_alpha intersect K.

Since K subset HOD of D subset D, the same equality holds with HOD of D in place of D. If there is no self-HOD ground, HOD of D cannot equal K: that equality would make K a ground, and then HOD of K being a ground would force K=HOD of K. Therefore the residual HOD of D minus K is nonempty but lies entirely above alpha.

This is the exact remaining pattern: residual HOD information must survive at arbitrarily high ranks while disappearing below any prescribed rank in sufficiently deep grounds. A fixed set-sized library cannot supply it. Independent class tails have a separate known problem in this project: their surviving automorphisms prevent V=HOD(p) for every set p. Any positive variable-core scheme must check that obstruction simultaneously, rather than merely removing the old L ground.

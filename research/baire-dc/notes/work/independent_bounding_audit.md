# Independent audit of the fresh-branch argument

17 October 2026. I independently checked the proposed rank argument against Brendle, Judah, and Shelah, *Combinatorial properties of Hechler forcing*. The argument works after stating its ordinary-Hechler rank and old-name interpretation precisely. It proves the stronger conclusion that the terminal quotient adds a Cohen real on every cone. This is a deduction checked here, with no claim of publication priority.

## Source input and exact scope

BJS define the increasing-real presentation on printed page 2. Printed pages 4–5 contain Main Lemma 1.2 and, immediately afterward, the separate rank for ordinary Hechler forcing. The ordinary rank uses finite partial functions, not just initial segments. Its successor witnesses have one common finite domain and pairwise distinct values in each newly assigned coordinate. The authors explicitly state that the corresponding rank lemma and their Section 2 results hold for ordinary Hechler forcing. Theorem 2.1 then thins rank witnesses using an almost-disjoint family. [Primary PDF](https://arxiv.org/pdf/math/9211202).

The proof below uses that rank input. It does not substitute tree Hechler or increasing Hechler for ordinary Hechler. It also does not appeal to the paper's brief Luzin-set remark as an unproved Cohen conclusion.

## Statement

Let M be an inner transitive model of ZFC in N, where N also satisfies ZFC. Let x in 2^omega belong to N but not M. Let b be ordinary full-Hechler generic over N. Fix in M an injection

    e: 2^{<omega} -> omega

and a map v: omega -> omega with every fibre infinite. For any y define

    A_y = {e(y restricted to n): n in omega},
    f_y(e(y restricted to n)) = v(n).

Enumerate the positions at which b takes a value in A_x as k_0 < k_1 < ... and define

    c(j) = f_x(b(k_j)).

Then c is Cohen generic over M[b]. In particular it is unbounded over M[b]. The proof does not use equality of the two omega_1's. For the project's application it is enough to assume that N is a ccc extension of M.

## Old/full Hechler inclusion

Use the usual finite-stem, lower-bound presentation of Hechler forcing. Compatibility of two conditions is an arithmetic relation on their stems and bounds. An old maximal antichain has an enumeration in M because Hechler forcing is sigma-centered in M.

For such an enumeration, the statement that there exists a full-Hechler condition incompatible with every member is analytic with a real parameter in M. If it held in N, a ground-model tree on finite sequences would have a branch in N. If M believed that tree well-founded, its ordinal rank function would remain a rank function in N, a contradiction. Hence M would already contain a witness, contrary to maximality there.

Thus old maximal antichains remain maximal. The inclusion H^M into H^N is complete, and b induces an H^M-generic filter. For normalized conditions, the filter is recovered from b by testing whether the stem is an initial segment of b and b satisfies the tail bounds. This justifies the notation M[b].

An old condition deciding an old name for a natural number or for membership of a fixed finite string retains that decision in H^N. One can see this directly by choosing an old maximal antichain of deciding extensions and using its preserved maximality. No old dense subset is asserted to be dense as a subset of H^N.

## Rank data that remain usable

If E in M is dense in H^M, let Z_E be its set of initial-segment stems. In M, assign ordinary BJS ranks to all finite partial functions. A zero-rank function belongs to Z_E and therefore already has an initial-segment domain. For each positive-rank t choose in M a witness sequence t_k with:

- one finite domain F strictly containing dom(t);
- t_k extending t and having smaller rank;
- pairwise distinct t_k(i), as k varies, for each i in F minus dom(t).

These labels and witnesses remain valid ordinal-descent data in N. They need not be the ranks recomputed there.

If the ordinary rank lemma is formulated only for initial-segment stems, it still supplies all the finite partial ranks needed here. For a partial t, fill its finitely many holes in infinitely many ways, with pairwise distinct values at each hole. All resulting initial-segment extensions have countable rank. The supremum of those ranks is countable in M, so the rank definition gives a countable rank to t itself.

## Why a fresh branch avoids every thinned witness

Suppose J is infinite in M and (z_k: k in J) is an injective sequence of natural numbers in M. The assertion

    there exists y in 2^omega with infinitely many z_k in A_y

is analytic in old parameters. The same well-founded-tree argument shows that existence in N implies existence of such a y in M.

Apply this to each new coordinate of a rank witness, successively. If a branch exists, choose y in M and retain only its infinitely many hits. If none exists in M, none exists in N, so leave the index set unchanged. Each retained index set is infinite and belongs to M. For the fixed fresh x, every coordinate now has only finitely many A_x hits. In a chosen-branch case this follows because A_x and A_y have finite intersection, and the values at that coordinate are distinct. The finitely many successive thinnings preserve all previously obtained properties.

It follows that on the final infinite set of indices, all but finitely many witness functions add no A_x hits. All but finitely many also exceed any specified lower bound on the finitely many new coordinates. That last bound may belong to N.

## Cohen genericity proof

Fix in M an H^M-name D_dot forced to be a dense open subset of omega^{<omega}. For each finite string sigma, form in M

    E_sigma = {p in H^M: there is u extending sigma with p forcing u in D_dot}.

Each E_sigma is dense: below any condition, use the forced density of D_dot and strengthen to decide a finite witness u. Choose its rank data in M as above.

Take any full-Hechler condition q=(s,h) in N. Let sigma be the finite sequence of labels of A_x hits occurring in the initial stem s, in position order. This is a finite string of natural numbers, hence belongs to M even though its definition uses x.

Consider the finite partial functions t extending s, satisfying the lower bound h on newly assigned coordinates, and adding no A_x hits beyond those already in s. This collection is nonempty because s belongs to it. Select t whose old E_sigma rank is least.

If the rank were positive, thin its chosen witness sequence as above. Some witness t_k adds no A_x hit and meets the finitely many lower bounds. It belongs to the same collection and has smaller rank, a contradiction.

Therefore t has rank zero. It is an initial-segment stem, and there is an old condition p=(t,h_t) in E_sigma which forces some finite u extending sigma into D_dot. Merge h_t with h to obtain a full condition extending p and q. The stem t still produces exactly sigma as its A_x-label sequence.

Append finitely many A_x values whose labels spell the remaining entries of u. At each step a value above the current lower bound exists because every label fibre in A_x is infinite. Reset the lower-bound function on the enlarged finite stem if using the normalized presentation. This produces a full condition forcing u to be an initial segment of c and u to belong to D_dot.

Thus the set of conditions forcing c to meet D_dot is dense in H^N. The generic b meets it. Applying the argument to every such old name proves that c meets every dense open subset of omega^{<omega} in M[b]. An arbitrary dense open set in M[b] has a name forced dense open by the top condition after replacing its value outside the relevant Boolean condition with omega^{<omega}. Hence the restriction to total dense-open names loses nothing.

## Quotients and cones

Let R in M force the existence of a fresh binary real x_dot, and let B=RO(R*H_full). The canonical old terminal Hechler algebra A=RO(H^M) is complete in B by the preceding inclusion argument in each R-extension.

The top condition of B forces that the constructed c is Cohen over M[b]. Factoring by A therefore gives

    A forces that 1_(B/G_A) forces c Cohen over M[b].

Every positive quotient condition forces the same statement. Thus every positive cone adds a Cohen real and fails omega^omega-bounding. This does not use homogeneity or an inference from global nonbounding to local nonbounding.

Taking R=H proves the conclusion for Q_1. Q_0 is trivial, so the least ordinal alpha at which Q_alpha is nonbounding is 1. More generally the conclusion holds for every nonzero alpha for which the preceding full iteration adds a real.

## Audit verdict and limits

The proof's delicate steps are valid once the finite-partial-function formulation is used. The new branch is not a member of M's indexed almost-disjoint family, so quoting Theorem 2.1 alone would not suffice. The analytic existence argument above is the additional reason all witnesses can be thinned using old branches.

The rank input is an established source lemma whose ordinary version BJS state and leave to the reader. This audit checks the new deduction conditional on that stated lemma; it does not supply a new proof of the rank lemma itself.

No step proves Knaster or non-Knaster. In particular a quotient that adds a Cohen real may still be Knaster. The result sharpens the project's terminal-quotient analysis without settling its mixed sweet-core problem or its original BP consistency target.

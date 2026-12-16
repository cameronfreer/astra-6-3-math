# Restoring every label at a selected successor stage

12 December 2026. This is a local construction for the negative direction. The earlier proposed locks allowed a nontrivial tree to avoid all subsequent marked cylinders for as long as desired. That leads to the [next-hit obstruction](positive-marker-window-obstruction-2026-12-11.md). Here a tree may be wholly inside the next marked cylinder. The construction uses the last such collision to choose the rest of the lower profile.

## Frames

Use the uncountable regular and real tree systems of the [binary coding note](negative-regular-binary-coder-2026-12-11.md) and its real counterpart. A coordinate includes a certificate that the next tree's stem must extend. Basic restrictions preserve that certificate. We allow equivalent certificates, and require equality of profiles in the identities below, including the chosen certificates. Inclusion in comparisons of valid rectangles concerns the trees. The top tree and its basic restrictions require no upper information. Indices are ordinals starting at zero, and a cut is a nonzero limit index. The upper endpoint \(b\) is a cut.

A frame \(A\) assigns to each cut \(\alpha\le b\) a height \(h^A_\alpha<\kappa_\alpha\) and to each \(s\in{}^{h^A_\alpha}2\) a rectangle \(A^\alpha(s)\) on \([0,\alpha)\). In every such rectangle \(D\), at every internal cut \(i\) the tree \(D_i\) has stem of length at least \(h^A_i\), and

\[
 D\restriction i=A^i(\operatorname{stem}(D_i)\restriction h^A_i).
 \tag{1}
\]

Call this exact alignment. For a later frame \(B\) require greater or equal heights and

\[
 B^\alpha(s)\le^* A^\alpha(s\restriction h^A_\alpha),
 \tag{2}
\]

where \(\le^*\) means coordinatewise inclusion on a final interval. In a preparation one can require exact alignment only at the current last levels of a condition. Intermediate exposed levels between selected frames need only respect (2) and retain earlier witnesses for their public admissibility. The all-top frame at heights zero is an available initial comparison.

Fix a starting index \(n<b\), either zero or a successor. A new frame \(C\) will satisfy (1), (2) with respect to \(B\), and for all \(\beta>n\)

\[
 C^\beta(s)\restriction[n,\beta)
 \le A^\beta(s\restriction h^A_\beta)\restriction[n,\beta).
 \tag{3}
\]

This is exact temporal descent on a common suffix from the earlier selected frame \(A\). The frames \(B\) in between need not have given this descent.

## Input for a simultaneous request

We can do a pure restoration with no special nodes. For the version with a request, suppose we are given one selected path prefix through \(A\) at \(b\) and its rectangle \(D^*\), and an actual request \(p\) on \([n,b)\) extending \(D^*\) there. A permitted choice of top input at \(b\) extends the selected prefix. Assume that we can choose a \(B\)-input there whose label is eventually below \(p\). At each internal cut \(i>n\), every path through \(p_i\) gives a \(B\)-label eventually below \(p\restriction[n,i)\). For example, these assumptions follow from public witnesses through earlier heights, once those heights are exposed. At a first request \(A\) may be the all-top frame.

First produce a rectangle \(R\) and one distinguished node \(e_i\) at each active cut \(n<i\le b\), including a node at \(b\) on the permitted top tree. The new heights can be chosen during this construction. Require

\[
 \begin{split}
 &R\restriction[n,b)\le p,\qquad
 R_i\subseteq [e_i]\quad (n<i<b,\ i\text{ a cut}),\\
 &R\restriction i\le^* E_i,\qquad
 E_i=B^i(e_i\restriction h^B_i),\\
 &A^i(e_i\restriction h^A_i)=D^*\restriction i .
 \end{split}
 \tag{4}
\]

In tree notation containment in a cylinder refers to all paths, witnessed by the stem. The last identity follows from \(p\le D^*\) on the indicated interval, (1), and the selected input at \(b\). For \(n>0\), fill any free initial part of \(R\) by rank-zero trees and the appropriate earlier label, as detailed below.

There is a useful extra requirement. Partition the active cuts into finitely many pieces, each contained in an interval \((m,d]\) ending at a cut \(d\), with the following property for all cuts \(m<i<d\) in that interval.

\[
 E_i=E_d\restriction i,\qquad
 \text{some path in }(E_d)_i\text{ avoids }[e_i].
 \tag{5}
\]

To get the partition, start at \(d=b\), decide the indicated old prefix and use \(E_d\le^*p\). Choose \(m\) a successor or \(n\) far enough out so that \(E_d\) extends the old request on \([m,d)\). Put \(E_d\) there. At each internal cut \(i\) of this interval choose \(e_i\) along its tree, long enough to leave an alternate basic piece of that tree. Use the restriction to \(e_i\) for \(R_i\). All these restrictions preserve the outgoing certificates. At every internal cut the first assertion in (5) holds by (1). At a successor endpoint of the portion yet to be filled, retain its last requested coordinate and decrease the endpoint by one. When the remaining endpoint is a cut \(d>n\), choose the node \(e_d\) through its retained tree, restrict it, and repeat the graft below \(d\). Each new graft can use the original request on the unfilled interval. At the boundary the upper coordinate has only been strengthened. There are finitely many strict endpoint decreases. This proves (4) and (5). At special nodes set \(C^i(e_i)=R\restriction i\). Their exact alignment follows from the choices of \(R_i\). In a pure restoration omit all the \(e_i\)'s.

## Ordinary labels

We give the construction for the other nodes by recursion on \(\beta\). Write \(D=A^\beta(s\restriction h^A_\beta)\) and \(P=B^\beta(s\restriction h^B_\beta)\). Take

\[
 c=\min\{j\in[n,\beta):\ \forall k\in[j,\beta)\ P_k\le D_k\}.
 \tag{6}
\]

By (2) the set is nonempty. A value \(c>n\) must be a successor. Otherwise \(P_c\le D_c\) makes their decided inputs comparable and (1),(2) at \(c\) yield \(P\restriction c\le^*D\restriction c\), contradicting minimality. For each cut \(i>c\) the pair of labels at \(i\) read along \(P_i\) is exactly \(D\restriction i,P\restriction i\), with the same cutoff \(c\).

On \([c,\beta)\) mark a cut \(i\) as a forced collision if \(e_i\) is designated and **every** path of \(P_i\) goes through \(e_i\). Within each piece \((m,d]\) of (5) there is at most one forced collision. For if \(i<j\) were two, then \(P\restriction j=E_j\) by (1) in \(B\) at the input through \(e_j\). Thus \(P_i=(E_d)_i\), whether \(j=d\) or \(j<d\). This contradicts (5) at \(i\). There is therefore a last forced collision \(a\) whenever there is one.

* If there is a last collision \(a\), take \(R\restriction a\) as the new prefix below \(a\), and keep \(P_a\) through its forced \(e_a\). This prefix is below \(D\) on \([n,a)\), since \(D\restriction a=D^*\restriction a\) by (1) in \(A\), \(P_a\le D_a\) and (4). Retain the \(P\)-suffix strictly above \(a\), subject to the ordinary restrictions below.
* With no collision retain the suffix starting at \(c\). If \(c>n\), take the finite final string of coordinates below \(c\) from \(D\), down to the last cut \(j\ge n\) below \(c\) when one exists. At \(j\) choose a fixed basic restriction of \(D_j\) to the new height and fill below \(j\) with its already defined \(C^j\)-label. This label satisfies (3) against \(D\restriction j\) by (1) in \(A\). With no such \(j\) use \(D\) down to \(n\). An outgoing certificate at \(c-1\) is respected since \(P_c\le D_c\).
* At the retained ordinary cuts choose a canonical basic restriction of \(P_i\) to the new height avoiding \(e_i\) when it exists. This is possible since these are not forced collisions. Make the choice a function just of \(i,P_i,h^C_i,e_i\) with a flag for absence. Keep the noncut coordinates of the retained suffix.

If \(n>0\) and a free prefix below \(n\) remains, take the finite interval from the last preceding cut to \(n\) to consist of rank-zero trees. At the cut use the full tree restricted to a fixed input at its current height and the corresponding \(C\)-label below it. If no such cut occurs use rank-zero trees throughout the prefix. Choose the identical free prefix whenever this rule applies, including to \(R\). Frames at cuts below \(n\) can remain as in \(B\).

For exact alignment consider a retained ordinary cut \(i\). Its new input avoids the special node. On restricting to \(i\), the two comparison labels truncate, the least cutoff is unchanged and the last collision, if used, is unchanged. All the deterministic choices on the shared coordinates are identical. Hence its \(C\)-label equals the constructed prefix. At a forced collision the special-node rule gives exactly the chosen prefix. In a recursively filled prefix exact alignment holds by induction. All grafts at cuts have no adjacent predecessor certificate to check. Grafts at other boundaries were checked above. This proves (1) for \(C\). Eventual descent from \(B\) follows from the retained suffix or (4). Exact descent from \(A\) above \(n\) follows from (6), the prefix checks and (4). This proves (3).

## Reading the exceptional inputs

There is a version with a decoding rule, including at \(\beta=\alpha+\omega\) where earlier cuts need not be cofinal. Require every label function at \(\beta\) to depend on the binary input only through which of its designated nodes have been hit so far at that cut. Attach no extra tests to pure restorations. Intersections at limits preserve this property. In the construction above the only new test of the input itself is equality with \(e_\beta\). Even an earlier \(A\) used for comparison must be read by means of earlier tests, as when it is a checkpoint among the preceding levels.

In each selected piece \((m,d]\), also choose two disjoint basic restrictions of \((E_d)_i\) at every **noncut** \(m<i<d\). Put the first restriction in \(R_i\). In the ordinary retained suffix, whenever \(P_i=(E_d)_i\) use the second restriction. The instruction depends just on the coordinate and its old tree, so the preceding commutation under truncation is unchanged. In particular this does not change any certificate. At the cuts inside the piece the alternate basic piece was already available by (5).

Suppose now the actual paths \(x_i\) on a final interval below \(\beta\) are in the coordinate trees of each label along \(x_\beta\), eventually for each label separately. Given the record of earlier hits at \(\beta\), first compare with the earlier hits of a proposed \(e_\beta\). A difference rules out this hit. Otherwise the old profile \(P\) is exactly \(E_\beta\). In the piece ending at \(d\ge\beta\) that includes \(\beta\), this is \(E_d\restriction\beta\) if \(\beta<d\). A hit gives \(R\restriction\beta\). A miss gives a retained suffix disjoint from the corresponding \(R_i\) at every sufficiently late coordinate below \(\beta\). At noncuts this uses the two basic restrictions, and at cuts it uses (5) and ordinary avoidance. Thus the hit is equivalent to eventual membership of the \(x_i\)'s in \(R_i\) below \(\beta\). This gives a recursion without the upper path as a parameter. If the lengths of the hits are cofinal, their union recovers \(x_\beta\).

## Scope

The companion [limit argument](negative-restoration-limits-2026-12-12.md) explains how exact descent at checkpoints handles a limit of a controlled run. The lemma here is finite in the number of exceptional interval endpoints, regardless of the cofinality of \(b\). It does not require a permanent exemption for a fixed earlier tree. In particular the only alternate-piece requirement in (5) is for the tree in the one selected upper profile on its interval.

Several tasks remain. A preparation needs small initial orders and progressively distributive quotients, with valid interpretations of local trees after adjoining its own generic data. The coding version requires that only the stated tests be used, that each hit can be decoded as above, and that hits be cofinal on the actual generic. Finally the joint forcing has to be shown to give the asserted grounds through all heights. This local extension lemma alone proves none of those global conclusions.

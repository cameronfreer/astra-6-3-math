# Marking a simultaneous request when trees depend on the preparation

Working argument, 12 December 2026. This is the next part of [successor restoration](restoration-successor-2026-12-12.md). It treats the fact that a tree to be entered at a cut \(i\) may itself be a name depending on the preparation at \(i\). It is conditional on the mixed-name and fusion properties below. The preparation and the ultimate class forcing require separate proofs.

## 1. Zero inputs and basic restrictions

In a current frame impose a special rule for the zero input at each cut. Its entire lower profile consists of full rank-zero trees, restricted at lower cuts \(j\) to the zero string of the current length \(h_j\). This is called the zero profile. It satisfies exact alignment, and it descends coordinatewise as all the heights increase. It supplies one compatible profile even when the lower support is cofinal in a new cut. The actual new marked nodes are always nonzero.

At a pure update above a frozen initial part, ordinary retained cuts must avoid the new zero cylinder. Count a forced zero as a collision. Two such collisions cannot occur in a retained suffix. Indeed at the higher collision the lower profile is the old zero profile, so at the earlier cut its tree is rank zero through the old zero string, with a nonzero extension to the strictly greater height. If there is one collision \(a\), use the new zero profile below \(a\). It extends the earlier comparison profile on the required coordinates, since the earlier input through the collision was also zero. This proves the pure version of the restoration lemma with this convention.

For a mixed request use a collision whenever the tree is covered by the union of the zero cylinder and the marked cylinder, omitting the latter if absent. Select one of the cylinders the tree meets, with a fixed choice in a tie, and restrict the tree basically into that cylinder. At a last collision use the chosen new label as the prefix. If the earlier comparison is \(D\), the old input there gives \(D\restriction a\), by inclusion on the retained suffix and exact alignment. So the necessary prefix inequality follows from the selected label's own restoration inequality. This generalizes the proof with a single exceptional cylinder.

The noncut splitting convention simplifies as follows. In an active update fix two disjoint basic restrictions of each noncut tree, by a fixed local rule. On the retained ordinary suffix always take the second one. For an actual request take the first on each selected interval where the tree comes from the endpoint label. Only use actual restrictions, retaining the old certificates. When a frozen part is to remain unchanged this rule concerns the active interval alone. In particular the comparison between two outcomes with identical previous profile does not require a condition at a lower cut to know the identity of the higher selected tree.

## 2. Inputs needed from the preparation

Use the notation of the preceding lemma, with top \(b\) and a lower start \(n\) zero or a successor. Work above a fixed lower preparation generic when necessary. The following are the hypotheses used here.

* Programs at \(i\) can use the sequence of bounded preparation generics strictly below \(i\). They can use earlier programs at \(i\), and bounded names for earlier tree systems and their trees. Their outputs depend on the input at \(i\) only via earlier designated hits, zero tests, and a possible new designated hit. This includes reading older frames of the same preparation condition. Old comparison frames used below are available in this sense.
* For a family of names \(z_i\) for elements of \(H_{\kappa_i}\) indexed by active cuts, a pure refinement makes their values readable by programs of hereditary length at most \(\theta_i\) from the bounded generics strictly below \(i\). It can raise the next heights above the ordinal bounds so obtained. The claim is only about values forced by that refinement. For hypothetical tuples outside that cone one can impose default outputs. Trees of size \(\kappa_i\) are not among the small objects at \(i\).
* The pure refinements can be made to restore the preceding checkpoint exactly on \([n,\beta)\) at every active \(\beta\). At limits of the indicated lengths the [intersection rule](negative-restoration-limits-2026-12-12.md) is available. In the use of countably many rounds below, \(n>0\) is simplest. If the first coordinate is the real coder, run the pure rounds above coordinate zero, leaving coordinate zero literally unchanged in the pure restorations.
* At finitely many boundary positions \(d\) we may use names for actual trees and their certificates when computing at **higher** cuts. These are names over a fixed bounded stage before the next cut. This follows, for example, by deciding a name for an index in the lower model, since the tree has hereditary size at most \(\kappa_d\) up to the bounded history and ranks used in its certificate. One may instead use a bounded stage through \(d+1\) or \(d+2\).

A useful route to the second hypothesis is to enumerate all small programs at \(i\) by \(\kappa_i\) ordinals, prove that every possible \(z_i\) is represented, and then read just the ordinal indices. For a bounded collection of cuts below the first inaccessible, assign to each \(i\) a \(k(i)<i\) such that fewer than \(\kappa_{k+1}\) indices are assigned to \(k\). The choices may start above a specified frozen prefix, assigning the first active cut to that prefix when needed. In the fusion at \(k\), decide those indices as names over the frozen forcing through \(k\) using distributivity above it. A mixture of at most \(\kappa_k\) programs at \(i\) still has a code of size \(\theta_i\). This is important at a limit of cuts, where waiting until all smaller cuts are frozen can be too late to decide an ordinal index.

## 3. The countable preliminary run

Start with a previous control \(A\), an intervening preparation and a name for an actual request \(p\) on \([n,b)\) as in the successor lemma. There is also an actual top tree at \(b\). The request extends the selected \(A\)-profile on \([n,b)\). Its old public witnesses have been exposed. For a first control the formal all-top frame can be used, with no descent requirement on an actual earlier control.

Fix a current checkpoint \(B_0\). In the intended extension carry out the finite decreasing-end normalization of the successor lemma using \(B_0\). At each endpoint \(d\) use a fixed name \(y_d\) for a nonzero path through the retained \(p_d\), or through the top tree for \(d=b\). Decide the finitely many ordinal endpoints and cutoffs by further strengthening, still keeping \(B_0\) as a comparison. The pieces have the form \((m,d]\), with \(m\) a successor or \(n\). Between these pieces only finitely many original requested coordinates remain. At any such endpoint \(d\),

\[
 E^0_d=B_0^d(y_d\restriction h_d^0),\qquad
 E^0_d\restriction[m,d)\le p\restriction[m,d).
\]

Make countably many pure checkpoints \(B_j\), each restoring the preceding one. Hence the profiles

\[
 E^j_d=B_j^d(y_d\restriction h_d^j)
\]

descend **on the entire interval** \([m,d)\), even though the decisions and dense refinements between checkpoints can change the profiles on bounded initial intervals. For each internal cut \(m<i<d\) write \(T_i^j=(E^j_d)_i\) for the actual tree. At the next pure refinement require the following data.

1. Read \(s_i^j=\operatorname{stem}(T_i^j)\restriction h_i^j\) by a lower program at \(i\). Read the bit saying whether \(T_i^j\) is exactly the full tree restricted to \(0^{h_i^j}\). Raise \(h_i^{j+1}\) strictly above the length of \(\operatorname{stem}(T_i^j)\).
2. At each endpoint \(d\), read \(y_d\restriction h_d^j\) by a lower program at \(d\). Raise \(h_d^{j+1}\) past a splitting level on \(y_d\) in its fixed tree above \(h_d^j\), and past a nonzero bit of \(y_d\).

All these inputs below their respective cardinals have names even for trees that will be determined only after the preparation. A perfect binary tree of the stated kind splits on a club along every path. No demand has been made to name the entire tree at its own height.

Put \(\lambda_i=\sup_j h_i^j\), and compute the virtual limit frame \(B_\infty\) by intersections. The virtual levels need not be recorded separately. For an internal cut put

\[
 T_i=\bigcap_{j<\omega}T_i^j,\qquad
 s_i=\bigcup_j s_i^j .
\]

The stems of \(T_i^j\) are splitting nodes, strictly increasing and cofinal in the height \(\lambda_i\). Every later one splits in every earlier tree by inclusion. Their union \(s_i\) therefore splits in \(T_i\), by closure of splitting nodes. At an endpoint put \(s_d=y_d\restriction\lambda_d\), also a splitting node in the retained tree by clause 2. Thus at all these cuts one can take a prescribed one-bit continuation without deciding a name for the next bit of \(y_d\).

## 4. The final marked update

At a cut with \(s_i\ne0^{\lambda_i}\), choose \(h'_i=\lambda_i+1\) and \(e_i=s_i{}^\frown 0\). At an internal cut with \(s_i=0^{\lambda_i}\) and all the rank-zero bits in clause 1 true, take \(h'_i=\lambda_i+2\) and \(e_i=s_i{}^\frown 10\). Its tree is full above \(s_i\). At a remaining internal zero cut take \(h'_i=\lambda_i+1\) and \(e_i=s_i{}^\frown 1\).

There is at most one of the last kind per piece. A higher \(s_k=0^{\lambda_k}\) in the piece implies that for every \(j\), the projection of \(E^j_d\) below \(k\) is the zero profile by exact alignment. Thus every earlier internal cut has all its rank-zero bits true.

Use the normalized intervals from \(B_\infty\), taking the actual restriction to \(e_i\) at cuts, the first basic restrictions at noncuts in those intervals, and retaining the requested boundary pieces with their chosen endpoint restrictions. This gives \(R\le p\) on the active interval. Exact alignment of the virtual frame gives, for \(m<i<d\),

\[
 B_\infty^i(s_i)=B_\infty^d(s_d)\restriction i .
\]

Consequently a program at \(i\) can reconstruct the portion of the proposed \(R\) in its own piece strictly below \(i\) from its **own** virtual label, using lower marked nodes. It does not need the program at \(d>i\). Earlier complete pieces and the finite intervening boundary coordinates use the lower data from §2. At every internal cut except the possible last exceptional zero of its piece, \(T_i\) has a path outside the two designated cylinders. For nonzero \(s_i\) use the opposite split. For a zero full tree use an available different nonzero continuation. At any ordinary noncut the second basic restriction is disjoint from the first.

This is an update from the virtual \(B_\infty\), restoring **the original** \(A\) on the common interval. On every true selected input the new profile restores \(A\) since \(R\le p\) there, and comparison with the virtual frame holds on the appropriate final interval. In taking the virtual intersection the retained suffix of every ordinary updated label is below a genuine virtual profile. Thus eventual descent from all intermediate earlier levels is retained.

## 5. Totality checks on additional tuples

If the syntax requires correctness on more lower tuples than those realizing the actual request, impose local checks before designating \(e_i\). The finite partition of the cuts is shared. Use a legal greater height and no new marker whenever the data are invalid. At cut \(i\) require the following before using the proposed special label.

* The new node is nonzero. The proposed lower label is legal, aligned with the already defined lower levels, eventually below the virtual old label, and below the \(A\)-label on the whole required interval.
* Within the piece there is at most one designated node of the form \(0^{\lambda_k}{}^\frown1\) of height \(\lambda_k+1\), counting the proposed one. These are precisely the designations that can cover an old zero-profile tree together with the new zero cylinder.
* The virtual label at the proposed input has, at all earlier cuts of the same piece except at most one, a path through that coordinate outside its two new exceptional cylinders. At noncuts on a final interval require that the proposed outcome is disjoint from the ordinary second basic restriction of this virtual label.

These tests use only earlier coordinates and the local virtual and comparison levels. A missing proposal uses the ordinary update, retaining the zero rule. A deterministic default is also needed for malformed codes so no partial evaluation is used. In any ordinary restoration, a later forced collision via a new designated node entails that the virtual old prefix equals the virtual label tested at that input. Thus it permits at most one earlier forced collision in the same piece. A later collision via the zero node gives the same bound by the second test. Each piece has at most two collisions and the last-collision construction applies even for these additional tuples. The decoding argument still goes through since at most one exceptional earlier cut per piece can fail to separate by an alternative. On tuples realizing the preliminary decisions, induction on \(i\) gives acceptance of every proposal by §§3–4. If a formalism requires witnesses to public admissibility as well as alignment, the current lower levels themselves supply the witnesses.

## 6. First nonzero information

Zero tests introduce a bounded initial ambiguity in recovering a history from its hits. One can use the ordinal of the first nonzero bit as an extra parameter at a single cut. For a whole interval a sufficient dense condition is a rectangle whose trees at every cut have nonzero stems. A simultaneous genuine activation through a request gives exactly this. If the rectangle belongs to the old alphabet, the entire list of these ordinal parameters belongs to the old model as a set. Thus one need not assume a separate sequence agreement for an arbitrary number of such parameters.

## Status

The splitting argument uses the precise closure of the binary trees, and the comparison on all the old intervals, not simply eventual comparison at the preliminary checkpoints. Remaining dependencies include well-defined mixed terms, actual fusion and restriction to lower generics, and the simultaneous distributivity and factorization argument for the final tower. In particular an unqualified claim that any old perfect tree can be entered by an arbitrarily late next marker would be incompatible with the intended minimality.

# A Cohen obstruction from unbounded choices of the next marker

11 December 2026. The main result in §1 uses just unbounded next-hit choices on a dense set. It tests [the lock proposal](negative-locked-normalization-2026-12-11.md) against its use for the [minimal binary coder](negative-regular-binary-coder-2026-12-11.md). The following sections give the earlier arguments for stronger specific hypotheses. A single isolated response is compatible with the obstruction.

## 1. The general theorem

Work in a ground \(M\). Let \(\kappa=\theta^+\) with \(\theta\) infinite and \(2^\theta=\kappa\), so \(\kappa^\theta=\kappa\). Let \(Q\) be a set forcing adding no ordinal sequences of length below \(\kappa\). Let \(\dot z\) be a name for a sequence of ordinals below \(\kappa\), of length at most \(\kappa\). The sequence may have variable length.

Suppose densely many conditions \(p\) force a fixed old initial segment \(u\) of \(\dot z\), of length \(\gamma<\kappa\), such that

\[
 \{t<\kappa:\exists q\le p\quad
 q\Vdash \check u\,{}^\frown\langle\check t\rangle
       \text{ is an initial segment of }\dot z\}
\]

is unbounded in \(\kappa\).

**Theorem.** \(Q\) forces that \(M[\dot z]\) contains a Cohen subset of \(\kappa\) over \(M\).

**Proof.** In \(M\), enumerate all \(\theta\)-tuples of nonempty binary strings of lengths below \(\kappa\) as \(d_\alpha\), \(\alpha<\kappa\). For each \(0<t<\kappa\) fix a surjection \(a_t:\theta\to t\), and put \(a_0(\xi)=0\) for convenience.

From \(z\) form \(\theta\) candidate outputs \(C_\xi\), \(\xi<\theta\). At the occurrence of an entry \(t\) of \(z\), append to \(C_\xi\) the string

\[
                  d_{a_t(\xi)}(\xi).
\]

The concatenations have length at most \(\kappa\) by regularity. A candidate which meets every old dense open subset of the initial-segment forcing \({}^{<\kappa}2\) has length \(\kappa\), using the dense sets of conditions with prescribed minimum lengths, and is Cohen over \(M\).

Suppose a condition forces that none of the candidates is Cohen. In any such extension choose for each \(\xi<\theta\) an old dense open set \(D_\xi\) missed by all initial segments of \(C_\xi\). If an output is too short, a minimum-length dense set works. All these chosen sets are from one old set, and their sequence has length \(\theta<\kappa\). Coding by an old well-order shows that the sequence is old. Hence a stronger condition fixes a single old tuple \(\langle D_\xi:\xi<\theta\rangle\) and forces the stated failures.

Strengthen to a good \(p\) and \(u\) as in the hypothesis. At the end of \(u\) all partial outputs \(v_\xi\) are fixed old strings of length below \(\kappa\). For each \(\xi\) choose a nonempty \(s_\xi\) with \(v_\xi\,{}^\frown s_\xi\in D_\xi\). Choose \(\alpha<\kappa\) with \(d_\alpha=\langle s_\xi:\xi<\theta\rangle\). Some extension of \(p\) forces the next entry \(t\) to be an ordinal greater than \(\alpha\). Since \(a_t\) is onto, there is a \(\xi<\theta\) with \(a_t(\xi)=\alpha\). This extension forces \(C_\xi\) to meet \(D_\xi\) at the very next output, a contradiction.

The tuple enumeration and the maps \(a_t\) belong to \(M\); they need not belong to any lower base. This suffices to contradict minimality over \(M\). Indeed splitting a Cohen subset along a fixed ground bijection \(\kappa\cong\kappa\times2\) gives two mutually generic Cohen subsets, each outside the ground and each absent from the extension by the other. Thus a minimal extension over \(M\) contains no Cohen subset of \(\kappa\) over \(M\).

### The bounded-branching form

If \(Q\) forces that there is no Cohen subset of \(\kappa\) over \(M\), then for every name for a function \(\kappa\to\kappa\) there is densely a condition forcing the function through a ground tree with at most \(\theta\) immediate successors at every node. Apply the theorem in the Boolean completion. Below any starting condition choose \(p\) with no good Boolean condition below it. For each possible prefix \(u\) under \(p\), the set of possible next entries under \(p\) and that prefix is bounded. Otherwise the nonzero meet of \(p\) with the Boolean value of having prefix \(u\) would be good. The tree of possible prefixes under \(p\) therefore works.

This applies also after parsing a name into successive blocks in any way definable using old parameters, provided each block belongs to a fixed old alphabet of size at most \(\kappa\). In particular all strings of ordinals below \(\kappa\) of lengths below \(\kappa\) together form such an alphabet.

### Unbounded choices at a limit

Here is a variant in which previously possible prefixes need not be fixed by one condition. Let \(S\) be a nonstationary subset of \(\kappa\), and let \(z:\kappa\to\kappa\) be named. Suppose densely many \(p\) admit some \(\lambda\in S\) such that

* \(z(\lambda)\) has unboundedly many possible values under \(p\);
* for each \(\alpha<\lambda\), the set of possible \(z\restriction(\alpha+1)\) under \(p\) has size at most \(\theta\).

Then a Cohen subset of \(\kappa\) over \(M\) again belongs to \(M[z]\).

Take a club disjoint from \(S\). Split \(S\) into \(\theta\) sets \(S_\eta\), each having at most one ordinal in each gap of the club, treating the bounded initial segment below its first element as one gap. Thus for every \(\lambda\in S_\eta\), the preceding points of \(S_\eta\) are bounded strictly below \(\lambda\). Use the tuple construction separately for the subsequence indexed by each \(S_\eta\), producing outputs \(C_{\eta,\xi}\). If all fail, fix the entire old tuple of \(\theta\cdot\theta\) many missed dense open sets, as in the proof above, and pass to a good \(p\) with \(\lambda\in S_\eta\). For each \(\xi\), at most \(\theta\) earlier output strings are possible at the input position \(\lambda\), by the boundedness of the earlier positions of \(S_\eta\).

For any family of at most \(\theta\) starting strings and any dense open set of strings, there is a single nonempty suffix extending every starting string into that dense set. Build the suffix by recursion through the family, extending it further at each step to handle that starting string, and taking unions at limits. Earlier successes persist by openness and the resulting length is less than \(\kappa\). Apply this to each \(\xi\) and the appropriate missed dense set. Encode all the resulting suffixes as one tuple, then choose a possible \(z(\lambda)\) exceeding its index. As before one coordinate necessarily succeeds, a contradiction.

Dropping the restriction on the possible \(\lambda\)'s is problematic. In any \(<\kappa\)-closed atomless perfect binary tree order with basic restrictions, at \(\kappa=\theta^+=2^\theta\), code \(z(\alpha)\) as a fixed ordinal code for the generic binary path restricted to \(\alpha\). In each tree, let \(\lambda\) be the first height with \(\kappa\) nodes. Such a height exists by splitting through \(\theta\) binary choices, assuming \(2^{<\theta}\le\theta\), as in the lock proposal. It is a limit, with at most \(\theta\) possible earlier prefixes at every shorter level. Yet a minimal perfect-tree extension such as the one in the regular coder note cannot contain a Cohen subset. Thus the hypothesis of individually narrow earlier levels does not by itself give the fixed-prefix conclusion at arbitrary limit positions.

### Application to surviving regions

Fix in \(M\) a list of exceptional nodes \(e_b\) at strictly increasing heights \(h_b<\kappa\) for \(b\) in a subset of \(\kappa\). Let \(x\) be the generic path, and \(z\) the increasing enumeration of the indices \(b\) for which \(e_b\subseteq x\). Suppose densely many genuine tree conditions \(T\) force a hit at a birth \(b\) and have the property that for each \(v<\kappa\) after \(b\) there is a genuine subcondition avoiding every subsequent exception through \(v\). Suppose also hits can be forced arbitrarily late below any condition. Then \(T\) fixes the whole hit history through \(b\) because earlier hits are read off \(e_b\). The surviving subcondition at \(v\) can be extended to force a hit later than \(v\), and then to decide the very next hit after \(b\). Thus the theorem applies.

The same proof works when the birth stem is an ordinary node, provided it fixes the entire hit history through its time. The history can even be empty. If genuine births at arbitrarily late times are themselves dense, the additional late-hit hypothesis is automatic. In the lock proposal a nonempty region at a bounded exposure supplies a genuine subcondition by the basic restriction convention. If the entire request order projects onto the given coordinate and every request can be strengthened to a genuine registration there, these registrations are dense in the coordinate order. This last condition must be verified for any particular preparation and its final coordinate forcing. The conclusion requires a fixed list of markers in the coordinate ground.

## 2. A single-output proof under the witness-height rule

Work in the model before forcing with \(Q\), at \(\kappa=\theta^+\) for an infinite cardinal \(\theta\) with \(2^\theta=\kappa\). Suppose \(Q\) adds no ordinal sequences of length below \(\kappa\), and has a name \(x\) for a member of \({}^{\kappa}2\). Consider a fixed list of binary nodes \(e_b\), \(b\in I\subseteq\kappa\), of strictly increasing lengths \(h_b<\kappa\). A hit at \(b\) means \(e_b\subseteq x\). Write

\[
 t_b=\min\{t\in I:t>b,\ e_b\subseteq e_t\}
\]

when this exists. Thus a path hitting \(e_b\) cannot have a later hit before \(t_b\). This is a bound calculated from the prepared list, independent of the rest of the path.

Suppose densely many conditions \(p\) have a witness \(b\) as follows.

1. \(p\) forces a hit at \(b\), and \(t_b\) exists.
2. At some height \(\lambda\) with \(h_b<\lambda\le h_{t_b}\), at least \(\kappa\) distinct values of \(x\restriction\lambda\) are possible under \(p\). Possibility means that some strengthening forces the specified old value.
3. At the first such width, the possible values contain all the cofinal paths of some subtree with at most \(\theta\) nodes and \(\kappa\) paths.

**Theorem.** Some cone of \(Q\) forces that there is a Cohen subset of \(\kappa\) over the ground. The same conclusion holds below a further cone of every starting condition.

### A uniform choice of readable heights

For a good condition with witness \(b\), take the first height \(\lambda\) with \(\kappa\) possible values. At earlier heights there are at most \(\theta\) values. The first height must be a limit since each binary node has at most two immediate successors. Its tree of earlier possible values has at most \(\theta\) nodes, and at least \(\kappa\) different cofinal paths of length \(\lambda\). There are exactly \(\kappa\) such paths by the cardinal arithmetic assumption.

The first height can depend on the condition. For each \(b\) with \(t_b\) defined, enumerate the candidates in \((h_b,h_{t_b}]\) by an at most \(\theta\)-long list, or by a list of length \(\theta\) with repetitions. Let \(D_\xi\), \(\xi<\theta\), consist of the good conditions with a witness for which the first height is entry \(\xi\) of its list.

Below any starting condition one \(D_\xi\) is dense below a further cone. Otherwise for each \(\xi\) there is a dense open set of conditions with no extension in \(D_\xi\). Their intersection is dense by distributivity, contradicting the density hypothesis. Fix the resulting cone and \(\xi\). Write \(\lambda_b\) for the height at entry \(\xi\) of the list for \(b\).

For each \(b\) with \(t_b\) defined, choose a coloring of the binary strings of length \(\lambda_b\) by the nonempty binary strings of length less than \(\kappa\), realizing every color on the cofinal paths of each subtree of \({}^{<\lambda_b}2\) with at most \(\theta\) nodes and \(\kappa\) paths. There are at most \(\kappa\) such trees since \(\kappa^\theta=\kappa\). Enumerate all tree and color pairs in length at most \(\kappa\), assigning each a fresh path. This is the same counting argument used for the [single countable boundary, §2](trace-assembly-countable-2026-12-11.md). In case there is no such subtree, use an arbitrary coloring.

The thinning to the common \(\xi\) is essential in this proof. Coloring at the later height \(h_{t_b}\) alone would allow arbitrary continuations of \(\kappa\) many paths from an earlier first width, exceeding the count of families in the preceding paragraph.

### Concatenation

In the chosen cone, concatenate in order of increasing \(b\) the colors of \(x\restriction\lambda_b\) for all hits with \(t_b\) defined. The output has length at most \(\kappa\) since every proper initial segment of the list contributes fewer than \(\kappa\) symbols.

Let \(D\subseteq{}^{<\kappa}2\) be any old dense open set for initial-segment extension. Take any condition in the cone and strengthen it to \(p\in D_\xi\) with a witnessing \(b\) as above. All earlier hits are determined by \(e_b\). Moreover if \(a<b\) is such a hit, then \(t_a\le b\), so

\[
 \lambda_a\le h_{t_a}\le h_b.
\]

The complete earlier output is therefore fixed by \(p\). Choose a nonempty binary string which, appended to this earlier output, gives a member of \(D\). By condition 3 and the coloring, strengthen \(p\) to force the required color. The output now has an initial segment in \(D\). Applying this also to the dense sets requiring prescribed minimum lengths proves that its length is \(\kappa\).

### Application to the proposed locks

For a tree \(T\) of the binary coder, the possible strings are exactly its nodes at the specified height. Basic restrictions are conditions forcing the corresponding prefixes. Every path through the earlier levels at a limit height below \(\kappa\) gives a node at that height by closure. Thus condition 3 holds.

Suppose a genuine response at a limit coordinate registers a tree \(T\) inside the exceptional cylinder \([e_b]\). In §2 of the lock proposal a height \(m(T)<\kappa\) witnesses \(\kappa\) nodes of \(T\), and every subsequent exception through that birth node must have height greater than \(m(T)\). If there is a next such exception, conditions 1 and 2 hold. If these responses are dense in the coordinate forcing and exceptional nodes can be required arbitrarily late, a next such exception necessarily exists: extend the condition to a later genuine response. Thus the theorem applies. No bound on the number of different trees registered at the same marker is used.

In a projection argument it suffices that every coordinate condition can be lifted to a full request, the full request can be strengthened to a genuine registered response, and its coordinate tree is a genuine strengthening. This gives density in the coordinate forcing when formulated inside its ground. A new exceptional list chosen only after the generic path is fixed does not meet the hypothesis.

This particular proof uses the witness-height rule. The theorem in §1 avoids that assumption.

## 3. An independent obstruction with few templates

Suppose instead that at each exceptional node \(e_b\) a family of at most \(\kappa\) registered requests is available, in the model before forcing with \(Q\). Let the union of these families be dense. Then \(Q\) has density at most \(\kappa\). If \(Q\) is atomless and \(<\kappa\)-closed, it adds a Cohen subset of \(\kappa\), regardless of the witness-height rule.

Here is a direct argument. Enumerate a dense family as \(\langle q_\alpha:\alpha<\kappa\rangle\). Work in the Boolean completion, constructing maximal antichains of positive conditions from the original order indexed by the levels of the full \(\kappa\)-branching tree of height \(\kappa\). At each successor step choose \(\kappa\) pairwise incompatible refinements under each current node, then extend to a maximal antichain of such size below it, deciding \(q_\alpha\) at step \(\alpha\). To obtain \(\kappa\) refinements split off a disjoint piece at each step along a single decreasing chain, continuing at limits by closure. No larger antichain exists by the density bound.

At a nonzero limit \(\gamma<\kappa\), for each branch of the preceding levels take the Boolean meet of its nodes. It is positive by closure. The resulting family is maximal by \(<\kappa\)-distributivity. The next round of splitting can take place below this positive Boolean value with refinements in the original order. Along any branch the original-order successor refinements suffice for subsequent uses of closure. Start the construction with the Boolean top. The union of the levels is dense, since the level deciding \(q_\alpha\) has elements below it. This presents the forcing as \({}^{<\kappa}\kappa\) with initial-segment extension. For instance, applying a fixed surjection onto two symbols at each position of the generic function produces a Cohen subset of \(\kappa\).

There is an important scope distinction. A bound of \(\kappa\) templates **so far** in a changing preparation does not give this last obstruction if the final forcing can use more than \(\kappa\) templates at the same marker. Conversely, §§1–2 work without template counts.

# A joint coding step with a small forcing first

This note gives the large-algebra part of an alternative to the purely minimal coding step at a successor of a singular cardinal. It assumes the local binary coder construction in [the regular coding note](negative-regular-binary-coder-2026-12-11.md). The new argument is a disjoint-refinement lemma and a way of using its witnesses inside a history-dependent fusion. A separate argument about small forcings and arbitrary grounds is needed for a class counterexample.

## 1. A disjoint-refinement lemma

Let \(\kappa\) be an infinite regular cardinal. Let \(B\) be a complete Boolean algebra with a dense \(<\kappa\)-closed presentation \(P\), and let \(A\subseteq B\) be a complete subalgebra. Write \(\pi:B\to A\) for least upper projection. Fix \(a>0\) in \(A\) such that every nonzero cone of \(A\) below \(a\) has density strictly greater than \(\kappa\).

For any list \(\langle p_i:i<\tau\rangle\) of conditions below \(a\), where \(\tau\le\kappa\), there are refinements \(p'_i\le p_i\) and pairwise disjoint nonzero \(a_i\in A\) with \(p'_i\le a_i\). Repetitions in the input list are allowed.

**Proof.** Maintain a current condition \(u_i\le p_i\) for every unprocessed request, initially \(u_i=p_i\). At step \(j\) choose a nonzero

\[
 a_j\le\pi(u_j)
\]

containing none of the \(\pi(u_i)\) for \(i>j\). Otherwise the projections that lie below \(\pi(u_j)\) form a dense family of size at most \(\kappa\) in this cone. Take \(p'_j\le u_j\wedge a_j\) in \(P\). The meet is positive by the definition of least upper projection. For each \(i>j\), shrink \(u_i\) in \(P\) below \(\neg a_j\). This is possible because \(\pi(u_i)\not\le a_j\). At every proper limit stage take a lower bound for each unprocessed request using the closure of \(P\). Every subsequent projection is disjoint from the earlier \(a_j\)'s, giving the conclusion.

One may strengthen \(p'_i\) further in any desired dense presentation. In particular the resulting presentation need not itself be closed.

## 2. Applying the lemma to an iteration

Work in a model \(M\). Set \(\nu=\kappa^+\), with \(\kappa\) uncountable regular, \(\kappa^{<\kappa}=\kappa\) and \(2^\kappa=\nu\). Let \(C={}^{<\kappa}2\) ordered by extension, \(c\) its generic. Suppose \(\dot Q\) is a \(C\)-name for a \(<\kappa\)-closed forcing with \(\nu\) stages of at most \(\kappa\) many conditions each. Conditions of each stage are indexed by ordinals \(<\kappa\), with unused indices permitted. We use a rank and an index to name them. Write \(P=C*\dot Q\) and \(B=\operatorname{RO}(P)\). The iteration has a dense \(<\kappa\)-closed presentation by the usual two-step closure argument. A dense family consists of pairs \((d,q)\) where \(d\in C\) forces that \(q\) is an available ordinal index for a condition. No simultaneous decision of the whole tree coded by that index is needed.

Let \(A,a\) be as in §1. Fix a pair \(b_0=(d_0,q_0)\le a\). For each \(\gamma<\nu\) make a table of all triples

\[
 (q,d,j),\quad\operatorname{rank}(q)\le\gamma,\quad d\le d_0,\quad
 d\Vdash q\text{ is available and }q\le q_0,\quad j\in 2 .
\]

There are at most \(\kappa\) entries. Apply §1 to the repeated pairs \((d,q)\) in this table. Obtain

\[
 (d^*,q^*)\le(d,q),\qquad
 (d^*,q^*)\le a_{q,d,j}^{\gamma}\in A
\]

where all the Boolean values displayed for this table are pairwise disjoint. Strengthen \(d^*\) to length at least \(\ell\) whenever the table is to be used at a fusion pass \(\ell<\kappa\). One can either make tables indexed also by \(\ell\), or first insist on length at least an ordinal prescribed by the table index. In what follows use tables indexed by \((\gamma,\ell)\). Denote a strict upper bound on all returned ranks by \(F(\gamma,\ell)<\nu\).

Here is the important point about the dependence of \(q\) on \(c\). Fix \(j\), and suppose in \(M[c]\) that a particular available \(q\le q_0\) has been chosen using the whole earlier fusion, potentially by looking at \(c\). Provided \(d_0\subset c\), the truth lemma supplies \(d\subset c\) forcing that this fixed ordinal index is available and lies below \(q_0\). For every \(e\le d\), the entry \((q,e,j)\) exists and its returned \(e^*\) strengthens \(e\). Thus the returned stems for \(q,j\) are predense below \(d\), and at least one lies on \(c\). The ordinary genericity argument applies since the ordinal index \(q\) and the table lie in \(M\). Choose any such entry in a fixed order. Its returned tree is an available refinement in \(M[c]\).

The decoder need not know \(q\), \(d\), \(c\), or the prior fusion choices to identify the **entry**. It needs only the table index \((\gamma,\ell)\) and the truth values of its Boolean labels. At most one entry in the entire table is true. The disjointness is global within a single table, including across different input \(q\)'s and across both values of \(j\).

## 3. Coding the truth values by old data

Assume that \(B\) is \(\nu\)-cc. Its density is at most \(\nu\) and its size is at most \(\nu^\kappa=\nu\), by the chain condition and \(2^\kappa=\nu\). Given a name \(\dot Y\subseteq\chi\) for an arbitrary ordinal \(\chi\), take \(A\) to be the least complete subalgebra of \(B\) containing its membership values. Choose in \(M\) at most \(\nu\) representative indices for its distinct membership values, and use the corresponding subset \(\dot Z\) of \(\nu\) as the list of generators.

Every element of \(A\) is the value of a well-founded infinitary Boolean formula in the bits of \(\dot Z\) with at most \(\kappa\) nodes. Indeed these values contain the generators, are closed under complements, and are closed under arbitrary joins since any join in \(B\) is the join of at most \(\kappa\) of its summands. For the latter assertion take a maximal antichain refining the family below its join. Adding one connective above \(\le\kappa\) syntax trees of size \(\le\kappa\) leaves a well-founded tree of size \(\le\kappa\). Formula truth on the actual set \(Z\) agrees with membership of its value in the generic ultrafilter by recursion, since that ultrafilter meets old maximal antichains deciding old joins.

Suppose \(K\subseteq M\) agrees on all sequences of ordinals of length at most \(\kappa\). Any \(\kappa\) many tables, together with all their formulas and the representative indices used by these formulas, have a code in \(K\). This includes representative indices in the possibly very large ordinal \(\chi\). The truth values relevant to those tables are therefore recoverable in every transitive ZFC model containing \(K\) and \(Y\).

## 4. The coding construction and reflection

Take the local hypotheses for the regular coder over \(K\) from [the prepared coding note](negative-prepared-coding-2026-12-11.md). In particular the upper input is \(H\subseteq\nu\) in \(M\) with proper initial segments in \(K\). For the large-algebra guesses use a diamond on \(E^\nu_\kappa\) of \(M\) computed at \(\alpha\) by a rule using only \(H\restriction\alpha\) and fixed \(K\)-parameters. This follows from the predicate assumption \(\mathcal P(\nu)^M\subseteq L[B_\nu,H]\) there. Include also a chain-condition guessing task, as discussed below. No guessing of the particular \(c\) is required.

Construct the binary tree system in \(M[c]\) along \(H\), with fixed choice rules coded in \(K\) or by \(C\)-names in \(K\). The system up to each stage uses only the indicated bounded history, those rules and \(c\). There are only set many bounded histories and all choices may be made uniformly for them. A stage producing two siblings uses the same \(c\) on both siblings. The earlier order, covering, homeomorphism and literal intersection rules are unchanged. Only modify the additional guessing task at the stages for large algebras.

For this task a guess consists of \(b_0\) and the **instruction** parts of the tables in §2, including the bound function. There is no test of the truth of the proposed Boolean formulas in the construction. In fact the formulas need not be guessed. An instruction is just the correspondence between ordinal input indices and output indices, stems and bounds.

After the forcing has been defined and its chain condition verified, use the full Boolean algebra in \(M\) to produce the actual tables for an arbitrary \(\dot Y,A,a,b_0\). Encode the tables as one subset of \(\nu\) by fixed tuple codes. There is a club of \(\alpha<\nu\) closed under the rank-bound function and the relevant coding and decoding functions. In particular at these \(\alpha\) every table indexed by \((\gamma,\ell)\) with \(\gamma<\alpha\), \(\ell<\kappa\), is entirely present in the restriction of the code, and all returned ranks are \(<\alpha\). Use the stationary correct guesses against this club. This order of argument needs no disjoint refinement inside the smaller forcing of ranks below \(\alpha\), which has density at most \(\kappa\).

At a guessed stage \(\alpha\) of cofinality \(\kappa\), run the ordinary fusion for the earlier order. Whenever \(d_0\subset c\), the specified \(q_0\) exists, and a seed starts below \(q_0\), use the new task at **every** split of that seed. First choose the two successor regions, including the already prescribed successor regions at limit splits. Choose available old leaves inside the regions. For each child \(j\) use the table at the prescribed bound for this pass to refine that child's current leaf using the method of §2. At wrong guesses simply skip the new task whenever the data or a requisite refinement is unavailable, has the wrong rank, or fails to refine the indicated leaf.

### Bounds known to the decoder

For a fixed starting seed index \(k\), the table bound at pass \(\ell\) must be independent of \(c\). A bound on the ranks of that seed's leaves is enough. No bound on the ranks of all seeds at once is asserted. Schedule the ordinary requirements by fixed lists of **indices**, allowing dummy tasks for indices not present in the actual \(c\)-system. At a large-algebra stage there is no extra predense family to seal apart from the earlier marked families.

Start with the rank of \(k\). Basic restrictions, decisions of closed sets by basic cylinders, and the leaf comparisons for disjointness do not raise the rank. For an old map or composition use a bound also including the ranks of its generating domain and range seeds. The local image and pullback rule preserves rank after local restriction. To refine into a marked family at rank \(\xi\), a later condition can be restricted basically by the covering rule, and an earlier condition has a seed of rank \(\xi\) inside it. At the equal rank one uses local covering, also available for same-rank intersections. Thus the maximum of the current bound and these finitely many task ranks, increased by a finite allowance for preliminary substages if used, suffices. Apply the predetermined bound \(F(\gamma,\ell)\) for the output of the extra table task. At limits of passes below \(\kappa\) use the supremum of the preceding bounds and the intersection rule. Since \(\operatorname{cf}(\alpha)=\kappa\), every bound used is still below \(\alpha\). Apply the same bookkeeping to both siblings. For an invalid table guess the scheduler may disable the new task as soon as a proposed bound is unavailable.

At a correct stage this gives a sequence of at most \(\kappa\) table indices in \(M\) for a given seed, independent of the actual \(c\). The schedule can use the old \(H\)-history through this stage. The table record for that seed belongs to \(K\) by §3. The two children of a split have different table entries because \(j\) is part of the input index. No leaf must be refined through a sequence of \(\kappa\) different Cohen requests at one pass.

### Chain condition

Use separate tagged guesses to seal predense families. For example a maximal antichain in \(C*\dot Q\) can be coded by pairs of ordinal indices from the dense presentation, with first coordinate in \(C\). On a club of \(\alpha\) its part at earlier ranks is predense in that initial two-step forcing. To see this, for each earlier indexed condition choose a compatibility witness and common refinement in the full order, and close \(\alpha\) under the corresponding rank functions. A pair of earlier indices forced to be available, ordered or compatible by a given stem can be checked using the bounded system whenever the actual witness ranks are included. In particular a common refinement witnessing compatibility is still such a refinement there.

In \(M[c]\), at a correct guess the second-coordinate family from pairs whose first stem lies in \(c\) is predense in the earlier \(Q\). This follows by taking the quotient of the predense subset of the earlier iteration by \(c\), or by applying the truth lemma to a putative counterexample. Seal it by the ordinary predensity task. The earlier part is then predense in the final iteration. Its size is at most \(\kappa\). Distinct tagged tasks are guessed simply by encoding a fixed tag near the start of the subset of \(\nu\). This proves the needed \(\nu\)-cc without using any large-algebra task. To seal a single finite power at a time one can likewise use separate tagged guesses and the product fusion of the regular coder if the second diamond is available in \(M[c]\).

## 5. The resulting dichotomy

Write \(G\) for the generic of the joint forcing, \(x\) for the branch through the tree coder, and \(Y=\dot Y^G\). Let \(a_{\rm small}\in A\) be the join of the elements whose cones have density at most \(\kappa\). Its cone also has density at most \(\kappa\) when it is nonzero, by the chain condition and the union of dense subsets of a maximal disjoint family of such cones.

If the small part is met, then \(M[Y]\) is obtained over \(M\) by a forcing of density at most \(\kappa\), by the complete-subalgebra correspondence for the algebra generated by the membership values. Otherwise use \(a=\neg a_{\rm small}\). For each \(b_0\le a\) in the dense presentation, take a correct stage above the rank of its second coordinate. In every \(C\)-extension through \(d_0\), the seed for \(q_0\) at that stage is a condition below \(q_0\). These seed refinements form a dense family below \(a\). Fix such a seed in the actual generic.

At pass \(\ell\), exactly one Boolean label in the corresponding table is true. Existence holds since the seed path passes through the chosen refinement for one child, its Cohen stem is in the actual \(c\), and the associated old tree is in the filter. Uniqueness holds by disjointness in \(A\). The table entry supplies the child \(j\) and a stem of \(c\) of length at least \(\ell\). Reading the \(\kappa\) entries from \(Y\) as in §3 gives \(c\) by union and the entire route of binary choices through the seed.

From \(c\), the bounded history \(H\restriction(\alpha+1)\in K\) and the old choice rules, the seed itself can now be reconstructed. Its route gives \(x\). The sibling marker decisions from the regular coder recover all of \(H\). The same old-path and local-neighborhood checks apply since the combined forcing is \(<\kappa\)-closed, and the tree system has not changed its local decision or separation requirements. Consequently every transitive ZFC inner model containing \(K\) and \(Y\) contains \(c,x,H\). If \(K,H\) already recover \(M\) in this sense, such a model contains the entire joint extension. The joint extension fails self-HOD by the weak homogeneity of the final tree forcing over \(M[c]\).

The alternative on the small part concerns \(M[Y]\), not an arbitrary inner model containing \(Y\) but missing parts of \(M\). Class use still requires control of those models, of the trace lifts across singular cardinals, and of the interaction of any preparatory forcing with the local hypotheses.

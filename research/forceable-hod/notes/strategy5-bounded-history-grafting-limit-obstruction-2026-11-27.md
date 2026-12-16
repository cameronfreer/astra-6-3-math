# A retained bounded history does not ensure later limit compatibility

27 November 2026. This note sharpens the 14 November countable fixed-record example by grafting it above an already selected level. It is a countertest to a proposed persistence certificate, not an impossibility theorem for a controlled construction.

## 1. The tail example used here

Assume kappa is regular uncountable, kappa^{<kappa}=kappa, and a normal kappa-Aronszajn tree of size kappa exists. The concrete case is kappa=omega_1 under CH.

For n<omega put A_n={m in omega:m>=n}. The modified restart construction permits every digit in A_n at a voluntary or forced restart; pending nodes require one such digit at the next step. Pad successor choices with kappa copies, and retain all short union histories. A live Aronszajn node has every bounded quotient lift. A pending node rejects exactly the next digits outside A_n and becomes live after a permitted reset.

Identify each resulting source with the same full tree P=kappa^{<kappa}. Require the source digit m in A_n to be one designated reset copy of quotient digit m at every node. The remaining successor bijections are free. The quotient map r_n:P->P is level preserving, onto at each bounded level, and has an honest kernel. Its full branch image is

    Y_n={x in kappa^kappa:{alpha:x(alpha) in A_n} contains a club}.

Every cofinal source branch has a club of restart positions: a bounded restart set would leave a cofinal Aronszajn path, and limits of restarts are pending and reset immediately. Conversely, reset on a club of A_n-positions of a target and follow Aronszajn paths in its bounded gaps.

For n<=N, r_n restricts to an open continuous surjection of Y_N with kappa-Baire fibers. At input digits in A_N it copies the designated reset digit. A fixed club of the target's A_N-positions therefore supports full fiber lifts, including above any permitted old cone. Interleaving kappa dense requirements with those resets proves fiber Baireness. Thus every finite family r_0,...,r_N has dense sealed compatible levels of size kappa by the reviewed common-space theorem.

But intersection_n Y_n is empty. Countably many clubs have club intersection, and no digit belongs to every A_n. Hence the countable family has no nonempty common invariant level. The complete 14 November construction also allows pairwise distinct proper kernels by prescribing one different identified pair at the first level of each map.

## 2. Retain an arbitrary compatible initial level

Let T be an old tree through a selected level L=T_delta, with |L|=kappa. Assume countably many old maps f_n:T->T are already fixed through delta. Each f_n is level preserving, represents an honest quotient relation E_n, and maps L onto L. The initial tree and maps need not be changed.

Above each t in L attach a copy of P. Write the node with tail s as (t,s), identifying (t,empty) with t. Order it by the old initial tree and by end extension inside its tail. For tail length alpha<kappa define

    F_n(t,s)=(f_n(t),r_n(s)).

On levels at most delta use f_n. This is a coherent level-preserving map on the enlarged tree through all levels delta+alpha for alpha<kappa. It is onto at each level: choose an old preimage t of the target root and then a bounded r_n-preimage of its tail.

The kernel relation agrees with E_n on the old tree. Above delta it says

    (t,s) equivalent to (u,v)
       iff f_n(t)=f_n(u) and r_n(s)=r_n(v).

Its quotient is represented by F_n with the target enlarged tree.

## 3. Honesty survives the graft

Within one tail, honesty is exactly the honesty of r_n. Across different tail roots with the same f_n-image, all tail copies are identical, so the same bounded lift is available above the other root.

For an old node below delta, a matching immediate old lift permits lifts to the selected level L by old E_n-honesty. The resulting old root has the required f_n-image. The tail root is live and permits any bounded quotient tail. Therefore the old node still has all bounded lifts required by honesty across the graft.

If an old matching lift already fails at the next old level, the original honesty witness remains unchanged. At a new pending tail node, a forbidden next quotient digit fails immediately, exactly as in r_n. Thus no new failure is postponed beyond the next-level test. This checks the only mixed old/new cases.

The original domain of every f_n, its values there, and the selected level L are retained literally. No old quotient map is reselected by a matching lemma.

## 4. Every finite next-level problem is solvable

Fix N and any family of at most kappa dense open seal requirements on the grafted tree. Above each root t in L, their restrictions give at most kappa dense open requirements on P. Pool these requirements over all t; the total remains kappa.

Choose a dense tail level D_N subset Y_N of size kappa, meeting all pooled seals and satisfying r_n[D_N]=D_N with dense selected fibers for n<=N. Let

    L_N'={(t,x):t in L, x in D_N}.

This is a dense selected level at delta+kappa, of size kappa, meeting every seal. It is invariant onto under F_n for n<=N, since both f_n[L]=L and r_n[D_N]=D_N.

Its kernel extensions are honest. For a requested root in the same old f_n-fiber, all roots are present in L_N'; above that root the dense r_n-fiber in D_N supplies the tail witness. The same old-level argument as in Section 3 supplies witnesses below delta.

Thus the common earlier level L is compatible with every finite next-cut problem, even with arbitrary kappa-sized dense seal families.

## 5. The full next-level problem has no nonempty solution

Let L' be any nonempty set of cofinal graft branches. If F_n[L']=L' for every n, every tail appearing in L' must belong to the full range Y_n of r_n for every n. This contradicts intersection_n Y_n=empty.

In particular, the existence of a common bounded selected level, unchanged values on that level, and solvability of every finite later problem do not ensure a common next level for the countable family. A certificate consisting only of that bounded history is insufficient.

## 6. Exact scope for the construction

The graft deliberately chooses incompatible future map continuations. It does not show that a construction controlling those continuations must fail. The first-enrollment Kurepa matching lemma remains valid: when H is new and honest at a selected Q, a new quotient isomorphism can be chosen to preserve Q at that one cut under its closed-presentation hypotheses.

What is missing is a restriction on allowed future continuations that can itself be preserved while admitting arbitrary actual future subalgebra data. A selected subsystem of inverse diagrams with closure and dense coordinate/fiber extension would be one sufficient form of such a restriction. Its availability for arbitrary new H is not proved; requiring all locally legal diagrams is already too strong by the earlier safe-map counterexamples.

This note does not prove a global selector theorem, eliminate any self-HOD ground, or resolve the original forceable-HOD implication.

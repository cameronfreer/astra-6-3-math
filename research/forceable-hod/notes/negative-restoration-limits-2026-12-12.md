# Completing a controlled run of exactly aligned labels

This is the limit part of a proposed replacement for the earlier lock argument. It uses actual coordinate trees and a hypothesis of exact restoration at selected checkpoints. It does not use a requirement that an earlier tree have arbitrarily late possible first hits at later exceptional nodes. That requirement creates a Cohen obstruction at successors.

## Local setting

Use regular-cardinal indices \(i\) as in [the local coding step](negative-regular-binary-coder-2026-12-11.md), with a cut at every nonzero limit index \(\alpha\). Each active cut has a height \(h_\alpha<\kappa_\alpha\) and a label \(P^\alpha(s)\) for every possible input of that length. If there are two input components, use the corresponding two prefixes. The label is a rectangle on the coordinates strictly below \(\alpha\). At every internal cut \(i\) its coordinate tree has stem of length at least \(h_i\), and

\[
 P^\alpha(s)\restriction i=P^i(u),\qquad
 u=\operatorname{stem}(P^\alpha(s)_i)\restriction h_i.
\tag{1}
\]

Use the same identity for an auxiliary rectangle called a *spine* on the current support. A spine is only one chosen rectangle and need not be an actual generic filter. Adjacent coordinate certificates are as in the local coding step. At a cut there is no immediate predecessor. The basic restriction of the full tree to any bounded input uses no upper history.

In the temporal direction, every later label is below every earlier one on some final interval below its cut, along the corresponding input. At selected checkpoints a stronger property is requested. Fix a lower start \(n\) for the run. If \(j<k\) are selected checkpoints containing the cut \(\beta>n\), require

\[
 P_k^\beta(s)\restriction[n,\beta)
 \le
 P_j^\beta(s\restriction h_{\beta,j})\restriction[n,\beta).
\tag{2}
\]

This is actual coordinatewise order on the indicated interval. The spine sequence is required to descend in the same sense on the common part of its supports. Heights below \(n\) can be held fixed. No exact temporal descent of all intervening frames is assumed.

## 1. A last-failure observation

Let \(D,P\) be labels at an old and a later frame of the same cut \(\beta\), with the specified input at the later frame extending the old one. Suppose \(P\le^* D\). Let \(c\ge n\) be least such that \(P_i\le D_i\) for \(c\le i<\beta\). Then \(c=n\) or \(c\) is a successor. Indeed if \(c>n\) is a limit, the tree at \(c\) on the later side lies inside the one on the earlier side. Their stems determine comparable inputs at \(c\). By (1) and temporal monotonicity at \(c\), \(P\restriction c\le^*D\restriction c\). This contradicts leastness. Also the least cutoff is the same on any restriction to an internal cut \(i>c\) whose labels in the two frames are read from these two profiles.

This observation is useful at successor restorations. It avoids a spurious issue about failures accumulating at the first index of the retained tail.

## 2. Taking a limit

Suppose a run of nonzero limit length \(\lambda<\kappa_n\) has cofinally many selected checkpoints, with increasing supports. Use all selected checkpoints in the following formulas. Each individual \(\beta\) in the union occurs at some checkpoint and belongs to all subsequent ones. If a cut first appears between checkpoints, the first newly selected label at that cut may serve as its baseline. There is no need to extend a nonexistent old checkpoint there.

For \(\beta>n\) put \(h_{\beta,*}=\sup_j h_{\beta,j}<\kappa_\beta\), with \(j\) ranging over the checkpoints at which \(\beta\) is already present. For each input \(s\) of this length define the new rectangle on \([n,\beta)\) by

\[
 P_*^\beta(s)_i=\bigcap_j
 P_j^\beta(s\restriction h_{\beta,j})_i .
\tag{3}
\]

Use the stated rank-controlled intersection operation at coordinate \(i\). If the index \(i\) also has a Cohen stem, take its union. The terms are decreasing by (2). The applicable upper certificates are compatible since at the next coordinate the stems extend every previous stem. Thus all earlier trees are along one history and its union is enough for the intersection. In particular the operation uses no unstated choice of a later history. At repeated equivalent tree presentations take the underlying tree and a common certificate as in the coding convention.

The lower histories in (1) commute with (3). At an internal limit \(i>n\) the new \(i\)-th tree has stem extending the union of the earlier decided prefixes. Write \(u\) for its prefix of length \(h_{i,*}\). At each simultaneous checkpoint \(j\) the \(i\)-label read from the \(\beta\)-label is \(P_j^i(u\restriction h_{i,j})\), exactly. Restricting (3) to \([n,i)\) and applying (1) at those checkpoints therefore gives

\[
 P_*^\beta(s)\restriction[n,i)=P_*^i(u)\restriction[n,i).
\]

Initial missing checkpoints have no effect on an intersection of a decreasing sequence. This proves the same assertion for the spine by the same argument. In particular it applies even if a history meets selected exceptional nodes cofinally often, or two histories first arrive at the same lower limit stem by different descriptions. For each fixed resulting lower input the entire necessary sequence of labels is determined.

The new labels extend all intervening earlier labels eventually. Given an intervening label, take any subsequent checkpoint and use (3) and the temporal eventual order from the intermediate time to that checkpoint. This argument also covers stages whose earlier names were not part of the controlled list.

For a run using \(n=0\) with \(\kappa_0=\omega\) there is no infinite \(\lambda<\kappa_0\). To use a positive lower start with an unrestricted prefix, one must provide the prefix separately. If all labels use a common unchanged region below \(n\), the argument is immediate. More generally, if the lower system below \(n\) is fixed, \(n\) a limit and \(h_n\) fixed, extend each profile by the label prescribed at the \(n\)-input of its tree there. The definition is coherent by the displayed restricted equality. At a successor \(n\), fill the finite interval from the preceding limit cut to \(n\) with compatible rank-zero trees, and fill below that preceding limit using its label. When (1) is required for all higher cuts, make the choice a deterministic function of the \(n\)-tree alone, so all equal restrictions receive equal lower parts. There is no adjacency requirement from an index without an immediate predecessor. This prefix convention is for the limit operation; if an application requires additional exact restoration below \(n\), it must impose that separately.

## 3. Extending a spine when the support grows

Here is a useful way to maintain the hypothesis about the spine for a pure restoration. Suppose the earlier controlled support reaches a limit cut \(b\) and choose an input \(s\) there, regarding its label \(D=P_A^b(s)\) as the spine below \(b\). Supports may be padded to end at a limit cut in this discussion. Let \(B\) be an intervening enlargement reaching a higher cut. First apply the proposed pure restoration on the old support through \(b\). Choose any extension of the distinguished input \(s\) to the new height at \(b\). Its restored label \(D'\) extends \(D\) on \([n,b)\) by (2).

At coordinate \(b\) take the full rank-zero tree restricted to that new input. This gives a normalized spine on \([0,b+1)\) and uses no certificate from \(b+1\). At every newly controlled cut \(\gamma>b\), replace the entire prefix \([0,b+1)\) by this same spine. Keep the old \(B\)-label on \([b+1,\gamma)\) if no further changes are needed there. Such a change is bounded below each new cut, so temporal eventual descent holds there. There was no earlier selected checkpoint at any of these new indices. Internal new cut identities hold because the substitution is identical in every new label. The crossing from \(b\) to \(b+1\) is valid by the rank-zero choice. If the heights above \(b\) have to be raised as well, the same argument works after any synchronized pure update on the new interval, since the inserted prefix does not affect that update.

Taking the new top label at a chosen input now supplies a spine for the next checkpoint, extending the previous one on its earlier controlled interval. If the supremum of a sequence of increasing supports is a new limit cut \(\delta\), intersect those growing spines coordinatewise as in §2. For each coordinate start the intersection at a checkpoint that includes it. The resulting rectangle supplies the initial label at \(\delta\) for the empty history, or a constant initial family at a newly chosen first height. The exact internal identities follow from §2. This avoids assuming that arbitrary preexisting labels on a cofinal collection of smaller cuts admit a thread.

If there are also genuine prescribed responses in the new interval, a single arbitrary prefix substitution need not respect those prescriptions. In that case the new actual response itself can serve as the spine whenever it extends the earlier one on the old controlled interval and satisfies the identities on its new support. Keeping old and new coordinates separate in the pure case remains useful for plays whose opponent has introduced a previously absent support.

## Scope

The limit proof needs (2) only across a cofinal subsequence of selected checkpoints after the cut joins the support. A cutoff varying with each pair of checkpoints gives no such conclusion. If a cutoff is allowed to depend on the cut but remains fixed throughout the run, (3) gives internal identities on the overlap of the two fixed tails. These are enough for an eventual witness. They may be too weak for the exact successor restoration rule. A common lower start avoids the loss. The construction of simultaneous successor restorations, including selecting actual exceptional nodes without adding Cohen over a proposed minimal factor, is a separate obligation.

# One genuine iterate ground suffices

Date: 28 November 2026. Audit of the extension.

Let C(V) mean that the self-HOD set-forcing grounds of V are downward cofinal among all its grounds. Uniform ground definability makes C a first-order sentence. Downward directedness of grounds and the intermediate-model theorem make C invariant throughout the set-generic multiverse, as proved in the companion low-code-removal note.

## The elementary transfer

Assume M_1^# exists and is fully iterable in an ambient universe U. Choose a real x coding M_1^#. The local theorem plus indiscernibility gives C(L[x]). The same local theorem supplies a genuine non-dropping iterate P of M_1 as a set-forcing ground of L[x]. Therefore C(P). The genuine iteration embedding j:M_1-->P is elementary, so C(M_1). The same argument gives C(N) for every genuine non-dropping iterate N of M_1, regardless of its size in U.

Consequently, if a model E has just one genuine non-dropping M_1-iterate as a ground, C(E) follows. The desired extraction theorem need no longer construct a cofinal family of genuine iterates directly.

## The exact Fuchs--Schindler interface

Fuchs and Schindler, Inner model theoretic geology, Theorem3.17, assumes V=L[A] for a set A, and a fine-structural inner model N with a Woodin which is normally short-tree iterable inside V. Its proof supplies a ground of V by a non-dropping genericity pseudo-iteration of N. It first moves the least measurable above the strict supremum of A, chooses the least violated extender-algebra axiom at successor stages, chooses the short branch at short limits, and stops at a maximal tree. The output is either a successor iterate or L[M(T)] for the terminal maximal T. This is the proof's assertion (*), not merely the theorem's displayed mantle inclusion.

If N is a genuine non-dropping M_1-iterate in U and the iteration is according to its canonical short branches, Local mantles of L[x], Section2, says that non-dropping pseudo-normal iterates of N are again genuine M_1-iterates. Thus the output P is genuine, is self-HOD by Ordinal definability in L[E] Theorem3.1, and has C(P) by the preceding elementary transfer.

To apply Theorem3.17 unmodified inside E=L[A], it suffices to verify that E has the definable canonical normal short-tree strategy for N. Full internal iterability and minimality are not hypotheses of Theorem3.17.

## Short-branch locality

Suppose N is a genuine external iterate and N is contained in E. Its set segments belong to E, and N=L[N|delta] is a definable class there. Consider an E-tree according to the canonical short strategy. At a short limit, the Q-structure is the appropriate canonical J-extension of the common-part model. This construction is absolute; its Q belongs to E and is the same Q in U.

The external strategy supplies a Q-guided wellfounded cofinal branch b. Restrict the proper-class source to a sufficiently high set segment so that the induced set tree retains all extenders used and its true branch model extends Q. The standard initial-segment restriction of a normal iteration tree provides this set tree; in the non-dropping total-extender genericity trees needed here, choose the initial height above the set of all required extender and Q preimages. The restriction and Q are in E.

Collapse their codes countable in a common ambient forcing extension. The existing b and its wellfounded model survive that forcing. Existence of a cofinal branch whose set direct-limit model is wellfounded and extends the specified Q is Sigma^1_2 in the countable codes. Shoenfield absoluteness gives such a branch in E[g]. Q-structure branch uniqueness identifies it with b. This makes b uniquely definable there from the old set parameters. Homogeneity of the collapse puts b in E.

Only an already existing external branch is used after the auxiliary collapse. No preservation of external full iterability under that collapse is asserted. The construction stops at maximal trees and never asks E for their external full-strategy branch.

This is the standard short-branch argument. An explicit supporting account is Lemma2B.7 of James Holland's notes on Sandra Mueller's CMI2019 HOD-computation lectures, which proves downward absoluteness of suitable short-tree iterability by collapse, branch absoluteness, uniqueness, and homogeneity. Its Lemma2B.10 and Theorem2B.11 then carry out pseudo-comparison and pseudo-genericity inside the corresponding relative constructible models. Fuchs--Schindler's proof of Lemma3.29 also explicitly uses Q as an initial segment of the branch model and absoluteness to put the branch in the inner model.

The source-application boundary is the standard set-tree restriction and Q-uniqueness just described. One can state the resulting extension conservatively with normal short-tree iterability in E as an explicit hypothesis; discharging it from the external genuine-iterate assumption requires this locality argument, not an assertion that full iterability is downward absolute.

## Resulting positive case and limitation

At the stated short-branch interface, if E=L[A] contains a genuine M_1-iterate, Theorem3.17 yields one genuine iterate ground P of E, and hence C(E). This includes generators A of arbitrary ordinal size; no countability of A is used.

The final equality E=P[A] uses E=L[A]. If all one knows is E=HOD_A, making A generic over P only yields P[A] contained in E. It gives no reason that E's additional HOD sets belong to P[A]. This is the precise unresolved step in extending this positive method to arbitrary forceable-HOD universes.

Sources:

- https://www.math.csi.cuny.edu/~fuchs/InnerModelTheoreticGeology.pdf (Theorem3.17, proof pp13--14; Lemma3.29, proof p21)
- https://arxiv.org/pdf/2103.12925 (Section2, genuine pseudo-iterate closure; Section3, local ground density)
- https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/ordinal-definability-in-lmathbb-e/806CE0541FC05B78824D1F55A1E7405D (Theorem3.1)
- https://dmg.tuwien.ac.at/sandramueller/conferences/CMI2019/HODComputationNotes.pdf (supporting lecture account, Lemma2B.7)

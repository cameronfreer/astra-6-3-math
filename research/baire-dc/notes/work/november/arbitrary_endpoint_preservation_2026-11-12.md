# Continuous terminal sides in the bounded UM comparison

The unrestricted endpoint-preservation assertion remains open. This note extends the fixed-side comparison to new terminal sides obtained by continuous reading of old head names. It also identifies a precise descriptive limitation of the argument. All forcing statements below concern the specified old head and endpoint names.

Let M be the original model. Let W contain the preparatory UM tree and the increasing compact sets K_j from `bounded_um_head_compression.md`. Write P for the fixed countable bounded-head forcing and H_W for full UM computed in W. Every member p of P is also a condition of H_W. The canonical interpretation of an old H^M-name under P is the interpretation induced by the M-complete head embedding.

## Finite-prefix comparison

For an old H^M-name z for a real, a finite word u, and p in P,

    some P-extension of p forces u to be a prefix of z

if and only if

    some H_W-extension of p forces u to be a prefix of z.

Use a countable old maximal deciding row for the finite assertion. Compatibility of p with an old row condition is equivalent in the two interpretations. A full-UM common extension gives a finite common frozen front. A sufficiently large K_j contains p's side and the finitely many old sides. Restrict it to this front to obtain a bounded common extension. The reverse implication uses that each bounded condition is itself a full UM condition. The same proof works for finitely many old head names and for an additional old Boolean requirement, by taking their joint deciding row.

Consequently, if D is a W-coded G_delta subset of the real-code space and H_W forces z in D, then P forces z in D. Write D as an intersection of open sets. Below any p the full forcing has an extension deciding a finite z-prefix inside the next open set. The finite-prefix comparison supplies a P-extension doing the same. This proves density separately for every open requirement.

This direction also applies below a fixed bounded p, with the hypothesis and conclusion restricted to that cone.

## A larger class of dependent terminal sides

Let z be any old H^M-name for a real. Let D be a W-coded G_delta set such that H_W forces z in D. Suppose f is W-coded and continuous on D, with values nonempty compact nowhere-dense subsets of Cantor space. It is enough to require the latter properties on every point of D. One can also enlarge D's code by the G_delta requirements expressing nowhere density of the compact value.

Consider the terminal condition

    q = (p, n, f(z))

in P followed by full UM. Its counterpart in H_W followed by full UM uses the same p, n and reading f(z). These conditions have exactly the same compatibility with each old normalized row condition of H^M followed by its full terminal UM.

Here is the proof. Let an old row condition be b=(h_b,m,S_b), where S_b is an old head name. Localize the name below h_b and give it an arbitrary valid default elsewhere. The finite assertion whether the two terminal sides can be united depends on their fronts at height max(n,m). For a full-forcing compatibility witness, first decide these finite fronts. Continuity of f on D gives a finite z-prefix which fixes the required f-front relative to D. Include the finitely many decisions about S_b and the old requirement h_b. The finite-prefix comparison supplies one bounded extension of p with those decisions. Both forcings force z in D, so the f-front is the same. Unite the terminal sides and freeze the larger height. This gives a bounded-head compatibility witness. The converse follows by the same finite-front reasoning, reversing the comparison.

Suppose c is a specified original Cohen endpoint in H^M followed by full UM. Use the countable-block robustness theorem from `planar_um_sections.md` to interpret its old rows as a Cohen reader in H_W followed by full UM. For a W-closed nowhere-dense F, the full counterpart of q meets some old c-row for a cylinder disjoint from F. By the preceding comparison q meets that same row. Thus no terminal condition of the displayed continuous form can force c in F. The assertion also holds if q has an extension whose side is contained in one such f(z), with the frozen front preserved. Enlarge to f(z) restricted to that front.

This strictly extends the fixed-side test. For example, for any W-compact nowhere-dense K and any old binary head name z, the side K+z is covered, since translation is continuous and every translate is compact nowhere dense. The code z may describe the entire head. Finite unions of such translated sides are covered too. More generally one may apply a jointly continuous W-coded family of homeomorphisms to a W-compact nowhere-dense set.

The G_delta requirement on D is only a sufficient way to transfer membership from full H_W to P. The compatibility proof itself works for any W-coded domain D with a fixed interpretation in the relevant extensions, provided both forcings force z in D on the cone being compared and f is continuous relative to D. A Borel domain with these two separately checked membership assertions is one example. The proof only needs a finite input prefix on which the required finite output front is constant relative to D. It is enough that both forcings put z at points of continuity of f relative to D, since such points supply exactly these neighbourhoods. A claim of separate continuity almost everywhere must specify the shared domain and verify both forced membership assertions.

A simple example has no constant compact bound. Let x be any specified old head Cohen factor, which P preserves as W-Cohen, and take the singleton side {x}. Below no P-condition is it contained in a fixed W-compact nowhere-dense set. The continuous-side argument nevertheless applies. A possible counterexample to arbitrary endpoint preservation must therefore evade this enlarged class of terminal tests, including its local compact enlargements.

## Why the finite-prefix argument stops at this point

For the head tree t let d_t(n) be the least level by which every length-n node has an extension outside t. Full H_W forces d_t eventually above every W-function. P cannot preserve all these F_sigma assertions.

Indeed, enumerate the countable P as p_i. For each pair (i,N), choose a distinct n at least N and a P-extension of p_i deciding d_t(n)=k. Put g(n)>k and give unassigned coordinates arbitrary values. This constructs g in W. For every N and every p_i there is an extension forcing d_t(n)<g(n) for some n at least N. Hence P forces infinitely many such inequalities. Full H_W forces the opposite eventual inequality. The set of d eventually above g is F_sigma in Baire space, so a blanket extension of the G_delta transfer is false.

The existence of a terminal UM side forcing c into a fixed closed set is an analytic obstruction in the head reading and the closed-set code. The nowhere-density requirement on the side is part of its witness. The finite-prefix lemma alone cannot transfer the negation of arbitrary such analytic obstructions. In particular the preceding diagonal function does not by itself supply an endpoint whose quotient fails Knaster.

The branch-selection example c=h_t(e), where h_t parametrizes the perfect head body and e is a terminal Cohen factor, is positive under this comparison. For every W-closed nowhere-dense F, P can force a nonempty head subcylinder disjoint from F inside each previously nonempty head cylinder, by adjoining an eventually-zero branch outside F and freezing a sufficiently long prefix. Thus t meets F relatively nowhere densely. This example is already within the earlier conditional countably-dense-factor strategy, so it is recorded as a check of the criterion rather than as a new route to the universal theorem.

No arbitrary mixed quotient theorem or full consistency repair follows from this note. Its additional conclusion is the exact transfer for the continuous terminal-side class above, including sides with no constant compact bound.

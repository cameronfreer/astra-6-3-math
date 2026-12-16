# Pure Hechler tails can make the coded obstruction meager

18 October 2026. Author-complete; submitted for independent review.

The coded pair-graph obstruction is not permanently nonmeager under
arbitrary Knaster continuations. Two full Hechler steps make it
meager in the situation below. The same cover remains valid through
a pure full-Hechler tail of total length at most omega_1. Independent
copies can later add new members outside that cover, which is the
specific operation used by the obstruction theorem.

## Statement

Work in M. Let r code a family (G_z:z in 2^omega) of graphs on
omega_1, with each edge determined by membership of z in an old
open subset of Cantor space. A restriction z in a fixed old
clopen set can be included in the definition of X_r. Assume

    Cohen forces G_z has no uncountable clique
    on the specified clopen domain.                         (1)

Define X_r in each extension by existence of an uncountable clique,
as in the coded pair-graph obstruction. Let B be a Knaster forcing
in M and put N=M[G_B]. Over N perform the full finite-support
Hechler iteration P_delta, where

    2 <= delta <= omega_1.

**Theorem.** There is a meager F_sigma code W in the first two
Hechler stages such that

    P_delta forces X_r subset W.                            (2)

The same W works for every delta in the stated range. No terminal
step after the omega_1-length limit is included in this theorem.

## Passing the Cohen assertion through the Knaster stage

The fixed countable Cohen forcing commutes with B. After Cohen
forcing, the fixed B remains Knaster and therefore cannot add an
uncountable clique to the graph G_z already present there. Thus

    N satisfies: Cohen forces (1).                          (3)

This uses Knaster preservation of absence of an uncountable clique,
not an assertion that membership in X_r is absolute under forcing.
In fact membership can change when an extension adds a clique.

## Countable full-Hechler tails

Let 2<=eta<omega_1. The audited local theorem says that the
completion of P_eta is topologically sweet and every specified
complete Cohen factor has sigma-linked quotient. Its local-cone
version applies to any P_eta-name x which a positive condition p
forces to be Cohen over N, even when x is not globally full-support.

For completeness, form the complete image K of the Cohen algebra
read by x inside P_eta restricted to p. This is a nonzero Cohen
cone. On the complement of p use the restricted image of the
first Hechler parity factor. The two branches together form a
complete atomless countably dense subalgebra of the full
P_eta-completion. Apply the audited arbitrary-Cohen-factor
theorem to it and restrict to the p branch. The remaining
quotient over K is sigma-linked.

By (3), G_x has no uncountable clique in N[x]. The remaining
sigma-linked quotient is Knaster and cannot add one. Therefore

    P_eta forces: if x is Cohen over N, then x not in X_r.   (4)

This statement covers actual Cohen values, not only globally
full-support names: a condition forcing a counterexample to
(4) supplies the local name and p used in the preceding argument.

The two-Hechler category-cover lemma supplies a meager F_sigma
code W covering the full interpretations of every N-old meager
Borel code. Those interpretations include all reals, at later
stages as well, which are not Cohen over N. The cover and its
meagerness persist through further forcing. Combining this with
(4) proves (2) for every countable eta>=2, using that same W.

## The omega_1-length limit

Every real in the finite-support P_omega1-extension is captured
by a countable initial stage P_eta. Nice digit names and their
countable hereditary predecessor dependencies have bounded
countable support in omega_1. Increase eta so that eta>=2.

Suppose a captured real x lies outside W and in the specified
clopen domain; outside that domain it is outside X_r by
definition. Membership in W is absolute, so x already lies
outside W at stage eta. The countable case says G_x has no
uncountable clique there. The remaining full-Hechler tail is
Knaster, and
Lemma 1 of the coded graph source prevents it from adding a
clique to that fixed graph. Thus x is still outside X_r at
the limit. This proves (2) for delta=omega_1.

The preservation step for the fixed graph is necessary. Capturing
the real x alone would not capture a possible later uncountable
clique witnessing membership in X_r.

## Meaning for an alternative repair

Take a Knaster source algebra with a bad Cohen quotient, such
as the retained abstract first-difference example. Its graph
code satisfies (1). A positive source condition puts its Cohen
real in X_r. The two following full Hechler steps nevertheless
make the entire then-interpreted X_r meager, and pure full-Hechler
continuations through the stated limit preserve the same cover.

In contrast, the independent-copy hypothesis of the coded
obstruction creates a new Cohen real over any stage containing
W and puts that new real into X_r. Such a real lies outside W.
The copy step therefore destroys the inclusion X_r subset W
for new real values, although W remains a meager Borel set and
continues to contain all the earlier values of X_r.

This gives a concrete distinction between the two continuations.
A different homogeneity construction could try to preserve these
full-interpretation graph covers instead of introducing fresh
bad copies. Pure Hechler continuations demonstrate that preserving
the covers is possible. They do not supply the missing extension
of the required partial isomorphisms or Boolean truth-value
control. No such alternative homogeneity construction is proved
here.

The length bound is substantive. A full terminal Hechler step
after P_omega1 is not a countable initial stage of this tail;
arbitrary mixed readers there return to the open quotient
problem. The theorem does not silently extend to that step.

## Exact retained inputs

* `coded_pair_graph_bp_obstruction.md`, clique preservation:
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`.
* `audit_countable_hechler_sweetness.md`, arbitrary countable
  full iteration and specified Cohen-factor quotients:
  `3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.
* `cohen_then_domination_meager_cover.md`, persistent full
  interpretation cover after two full Hechler steps:
  `1F3269C6945EACDC0071CE1BEC8F70DBBA2F8260A07139297E120A207E17FD54`.

This note gives a continuation mechanism and its exact limitation,
not a full repair or an actual mixed-Hechler counterexample.

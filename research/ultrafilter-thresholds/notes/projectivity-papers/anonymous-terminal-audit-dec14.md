# Audit of the transfer to arbitrary ZF models

This concerns the terminal implication in the 26-page draft,
`anonymous-sigma4-paper/main.tex`. The construction of one model
without a free ultrafilter would not suffice for this implication.
All checks below are internal to ZF. They therefore apply as well
to the proof interpreted inside an externally illfounded model.

## Before surjectivity

The only assumptions about the ambient ordinals used initially are
$\nu=\omega_1=\omega_1^L$ and $\kappa=\nu^+$. A countable sequence of
ordinals below $\nu$ can be coded by one real using the constructibly
least codes. Thus $\nu$ is regular. The failure of wellfoundedness of
a proposed diagram on ordinal indices has a real-coded witness, by
successively taking least eligible indices in a nonempty subset without
a minimal element. No general dependent choice principle is involved.

The code of a Skolem value is stored as the bits of a real wellorder
at the input position. Merely storing a graph on ordinal indices
would leave an unverified totality assertion. To identify an internal
node with $\nu$, both directions of its isomorphism with the full
external index sort have to be present. The same argument applies
to identifying the ordinal represented by a designated wellorder.

The relative list certificate only uses countable auxiliary
constructible levels to challenge its coloring on one or two nodes.
It covers a subset of $\nu$ if all its initial segments individually
belong to $L[x]$. It never requires a sequence of their constructibility
witnesses. The order in $\Gamma$ is recovered from $\Gamma$ alone.
An $L$-injection from its collapsed ordinal $\lambda$ into some
$\rho<\lambda$ would therefore have its coded graph in $L[\Gamma]$,
and hence on the list. It cannot have a constructible enumeration of
graph positions yielding a nonconstructible real. This is the entire
soundness argument for the constructible cardinal certificate.
Delayed approximation and tail capture play no role in soundness.

Two successful base certificates at the same index have the same
true constructible cardinal. Their continuous chains agree on a club
by regularity of $\nu$. The pattern and its first coordinate then
determine the same base. Coherent certificates exist for each finite
prefix. Uniqueness, followed by Replacement, gives the sequence of
bases. The mere existence of a sequence of nonempty sets of certificate
reals would not imply a sequence of choices from them.

Each given base certificate places the base in the constructible
universe of one real by absolute downward wellfoundedness and collapse.
The reals of $N_m=L(K_m)$ thus have an external wellorder and size at
most $\nu$ by CH in that real model. No simultaneous wellorderings
are needed. Every real occurs in one $N_m$, and individual rows of
a real-coded sequence can be read there. Given one wellordering of any
family of reals, if it met the complement of every $B_m$ one could
code the sequence of its first such members by a real. This contradicts
closure in the stage containing that real. Applying this to the
canonical codes of all initial segments of an arbitrary $a\subseteq\nu$
gives a single $N_m\subseteq L[x]$ containing those segments separately.
The relative list for $x$ suffices, and every entry has a $D$-code.

## After surjectivity

Every actual diagram on $\nu$ now has a code. The levels and their
satisfaction tables for any fixed height $\alpha<\kappa$ and base
in $H_\kappa$ have hereditary size at most $\nu$, by coding finite
descriptions with indices for the given level and base. This does
not require $\kappa$ regular. The hull computation for
$H_\kappa\cap L(K)$ can use an external wellordering of the base,
which need not belong to $L(K)$.

Two potential cofinality gaps in the local clause have bounded
solutions. First, $B_i\in X_i$ by external smallness and the hull
computation, so a premise $a\subseteq B_i$ has one witnessing level.
Second, the evaluation ordinal of a term is a literal member of
its finite tuple. All terms in $L_\delta(K_{j-1})$ therefore use
levels bounded by $\omega\cdot 3+\delta$. Success and failure of
every triple there, and minimality of the first successful level,
can be checked on the supplied bases and bounded level diagrams.
No quantification over an unbounded collection of charts is hidden
in this certification.

If $\sup_j\lambda_j<\kappa$, an external injection of the supremum
into $\nu$ has hereditary size at most $\nu$, hence belongs to some
$N_m$ by diagram capture. Its restriction to $\lambda_{m+1}$ is
forbidden. Thus cofinality follows without coding a sequence of
collapse maps. For arbitrary countable ordinal sequences, covering
is used inside the choice model $L[u]$ for that **one** sequence.
The order type of its constructible cover is below $\kappa$ because
it has an injection into $\nu$ already in $L[u]$. The cofinality
just proved gives an injection of that order type into $\nu$ in
one stage. The countably many resulting indices have simultaneous
constructible real codes, which together form a real at a later stage.

## The ultrafilter argument

The ordinal record for an intersecting label uses no choice of a
description. A single actual description witnesses smallness of
each fiber in the proof of Lemma 4.1. The map itself takes minima
of ordinals. All records of the countably many original labels and
the first obstructions reached on descent can therefore be combined
into a single subset of $\nu$. They are bounded by one stage by
diagram capture. For the parity argument it is important to record
the obstructions for the original labels separately, since descent
by the injective chart alone need not preserve membership facts.

For the sequence of intersections with $L_{\lambda_j}(K_i)$ each
intersection is hereditarily small by transitivity. The map to the
sequence of pairs at a fixed cutoff is injective. Each $X_m$ admits
an injection into $\kappa$ at a later stage by finite descriptions.
After encoding one sequence at a time and applying countable ordinal
capture, the sequences of resulting pairs are partitioned by two
integer indices into wellorderable pieces. These pieces are uniformly
defined even though their wellorderings are not selected simultaneously.

No free ultrafilter on $\omega$ implies countable completeness of every
ultrafilter, by pushing forward a counterexample to the first failed
test. For an ultrafilter on $\mathcal P^2(H_\kappa)$ take the pointwise
majority set. A free ultrafilter would concentrate on disagreements
meeting one fixed wellorderable piece of $\mathcal P(H_\kappa)$, by
countable completeness. Only then choose a wellordering of that one
piece and select the first disagreement. Its image ultrafilter is
free but lives on a set injecting into $\kappa^\omega$, impossible by
coordinatewise concentration. This step uses neither a choice of
wellorderings across pieces nor a choice of arbitrary representatives
of the members of $\mathcal P(H_\kappa)$.

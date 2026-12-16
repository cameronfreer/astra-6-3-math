# The finite condition part of an anonymous row

Research note, 14 December 2026

Work in ZFC after the initial collapse and club forcing of a
row. The elementary argument below gives the approximation
property needed for the three remaining forcings. For the
specializing forcing compare Chodounský and Zapletal,
[*Why Y-c.c.*, Corollary 3.3](https://arxiv.org/pdf/1409.4596#page=7).

## 1. The square criterion

**Lemma 1.** If \(P\times P\) is ccc, then forcing by \(P\)
does not add a new subset of an ordinal all of whose
restrictions to countable ground sets are in the ground.

**Proof.** Suppose \(p\) forces that \(\dot a\subseteq\tau\)
is such a counterexample. Recursively for \(\alpha<\omega_1\)
choose \(p_\alpha\le p\) deciding the entire restriction
of \(\dot a\) to \(\{\eta_\beta:\beta<\alpha\}\). This is
possible by the trace hypothesis. Since \(p_\alpha\) cannot
decide all bits, choose \(\eta_\alpha<\tau\) and
\(p_{\alpha,0},p_{\alpha,1}\le p_\alpha\) forcing opposite
values there. The pairs
\((p_{\alpha,0},p_{\alpha,1})\) form an uncountable
antichain in the square. Indeed both entries of a later
pair agree at \(\eta_\alpha\), while those of the earlier
pair disagree. \(\square\)

## 2. Specialization

For a tree \(T\) with no chain of order type \(\omega_1\),
let \(S(T)\) be the finite partial functions \(T\to\omega\)
injective on chains, ordered by reverse inclusion. Each
node has only countably many predecessors. The levels
may be arbitrarily wide.

**Lemma 2.** \(S(T)\) is ccc.

**Proof.** Suppose there were an antichain of size
\(\omega_1\). By the finite \(\Delta\)-system lemma and
thinning, the domains have a common root on which all
functions agree, and their petals are disjoint of some
fixed positive size \(k\). Thin further, by recursion, so
no node of a later petal precedes a node of an earlier
petal. At each step only countably many predecessors of
earlier nodes must be avoided, each in at most one petal.
Write \(t_{\alpha,i}\), \(i<k\), for the entries of the
petal at \(\alpha<\omega_1\).

For every \(\alpha<\beta\), some \(i,j<k\) satisfy
\(t_{\alpha,i}<_{T}t_{\beta,j}\), since otherwise the
two functions could be united. Fix a uniform ultrafilter
on \(\omega_1\) in this intermediate ZFC model. For each
\(\alpha\) one pair of indices \(i,j\) works for an
ultrafilter-large set of \(\beta\). Fix a single pair
working in this sense on an uncountable set of \(\alpha\)'s.
Any two corresponding \(t_{\alpha,i}\)'s precede one
common \(t_{\beta,j}\), by intersecting the two large sets.
They are therefore comparable. This gives the forbidden
uncountable chain. \(\square\)

The finite support product of these orders for an arbitrary
set of such trees is \(S(T^*)\) for their disjoint union
\(T^*\). Its square is the same construction for two copies
of the forest. A single shared root is unnecessary. Thus
Lemma 1 applies to the whole product.

The generic union is total, since any one new node may
be given a color outside the finite current range. To use
a strictly increasing rational function on the tree, first
associate to each node \(t\) the sum
\[
       r_t=\sum_{s\le_T t}2^{-h(s)-1}
\]
where \(h\) is the generic coloring. Choose the first rational
in a fixed enumeration lying strictly between the sum over
the strict predecessors of \(t\) and \(r_t\). If \(u<_T t\)
then \(r_u\) is at most the lower endpoint for \(t\), giving
the required strict increase. The construction uses the
convergent nonnegative series on the distinct chain colors.
Alternatively the clause excluding an uncountable chain
can use the coloring itself.

## 3. Coding and flips

For an almost-disjoint coding order with a finite binary
stem and finitely many restraints, conditions with the
same stem are centered by taking the union of their
restraints. Its finite support product and the square of
that product are ccc. Indeed on a \(\Delta\)-system of
finite coordinate supports thin to a fixed tuple of stems
on the root and amalgamate any two entries. This proof
allows distinct coding sets at distinct coordinates.
The same argument applies to independent Cohen reals.

These proofs apply successively inside the intermediate
extensions. If a subset of an ordinal has all countable
ground traces in the ground, its traces also belong to
each intermediate model on that model's countable sets.
Every such set is covered by a countable ground set,
since ccc forcing has this covering property by countable
maximal antichains deciding the entries of a name for
an enumeration. Intersect the old trace on the cover with
the intermediate set. Apply Lemma 1 backwards through the
three steps. Thus the finite condition part adds no new
such approximated set. This conclusion assumes the
absence of uncountable chains at the instant when each
tree is to be specialized. Ensuring that hypothesis is
the separate task of the initial forcing and the earlier
rows.

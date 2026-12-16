# Finite witnesses for an arbitrary endpoint name

2 November 2026. Author derivation only. No independent review or formal
verification. This isolates a step that does extend to arbitrary relative
Cohen endpoints. It does not establish the auxiliary genericity needed
to prove their Knaster quotients.

Work in W, let R be ccc, and put B=RO(R*H_full), A=RO(H^W). Fix any
B-name c for a binary real. When discussing its quotient, assume
F=<A,c> is a specified relative Cohen factor, with rectangles taken
inside the support of the raw name.

## 1. Nice names can be evaluated with certificates

Write c as an R-name for a nice H-name. For each n, choose a countable
maximal H-antichain (a_(n,j):j<omega) deciding c(n), with labels in
{0,1}. Allow zero entries for padding. Each nonzero a_(n,j) is an
H-condition with a finite stem and a function bound.

All of this is countably coded using R-names for integers. Add the
ordinal certificates for maximality from
[the ranked-evaluation theorem](ranked_evaluations_two_hechler_quotients.md),
Section 2. Explicitly, a row fails predensity exactly when a countable
tree has a branch coding an H-condition incompatible with every entry.
The tree reads finitely many code coordinates at each node. Since each
row is forced maximal, choose an R-name for an ordinal rank decreasing
on that tree. Include all the rank-value decisions as well.

**Lemma 1.** A filter H on R meeting these coordinate and rank deciding
sets evaluates the code to a valid nice H-name in any model containing
the evaluated code and ranks.

Each finite validity test is preserved by directedness. A failed test
would be decided incorrectly by one common strengthening in H. The
evaluated ranks decrease along every tree edge, by the same finite
decision argument. Thus all the predensity trees remain well-founded.
Pairwise incompatibility of row entries is a finite test on H-condition
codes. The rows are therefore maximal antichains, as required.

Here H need not be generic over W. If H is one of the branch filters
constructed from Split(R), all evaluations and certificates also make
sense at new branches in outer models. Ordinal decisions, as well as
integer decisions, are part of that construction.

## 2. The finite compatibility lemma needs no special reader

Suppose H evaluates the preceding code, producing a nice name eta_H.
Let d be full Hechler generic over a model containing that code. Put
c*=eta_H[d]. Suppose (d,c*) induces an F-generic extension of W with
the specified coordinates and raw support. Also suppose, for finitely
many original B-conditions q_i=(p_i,s_i,dot f_i), that

    p_i belongs to H,
    s_i is an initial segment of d,
    f_i[H](k)<=d(k) for k>=|s_i|.

Assume H meets the deciding sets for these additional bounds.

**Lemma 2.** The q_i have a positive common meet in B/G_F.

If not, choose a rectangle a meet [u initial in c*] in G_F which is
disjoint from their meet. Write a=(v,g) as an old H-condition. For
each n<|u| the H-generic filter determined by d meets the n-th evaluated
row in one entry a_(n,j_n)[H], with label u(n). These are finitely many
evaluated H-conditions in that generic filter.

Choose a prefix w of d extending v, all s_i, and all the stems of
those finitely many entries. Because all the entries belong to the
d-generic filter, w obeys their bounds at every newly specified position.
It also obeys the q_i's evaluated bounds and the bound g of a.

One condition r in H can strengthen all p_i and decide the following
finite data correctly: the selected entries are nonzero, their stems
and labels, and all relevant bound values up to |w|. It can also
decide every selected finite stem as a whole. Combine r with stem w
and the pointwise maximum of g, all dot f_i, and the bounds of the
selected antichain entries.

This is an original B-condition. It extends all q_i and a, and extends
an entry with the required label in each row n<|u|. It therefore
forces u initial in the original name c. This contradicts the chosen
rectangle and proves the lemma.

The proof uses finitely many antichain entries for the finite output
prefix. It does not require a continuous Borel representative of c,
or that c be a fresh-branch output.

## 3. What is still needed for the Knaster argument

Under coneFA_omega1(Split(R)), the branch-filter construction can meet
the countably many requirements above and the omega_1 many requirements
for a proposed bad quotient family. It produces valid evaluated names
eta_z in W[z], continuous evaluations of the relevant bounds, and an
uncountable ground index set J whose preterminal conditions belong to
every branch filter. Compactness bounds each evaluated family of bounds
by an old function. Old Hechler ccc then selects an uncountable index
set I already in W[d], exactly as in
[the full branching proof](branching_forcing_criterion_for_fresh_endpoints.md).

To finish by Lemma 2 one still needs a suitable auxiliary Cohen branch
z and full Hechler d over W[z] for which

    eta_z[d] is Cohen over W[d],                          (1)

and for which the pair is in the starting support. The countable
certificates in Lemma 1 prove only that eta_z is a valid H-name.
They do not prove (1). The original forcing assertion about c concerns
an actual R-generic extension; the branch filter is not such a generic.

For the controlled endpoint classes, a separate rank argument proves
(1). This note shows that finite compatibility itself is not an
additional obstruction to extending those proofs to an arbitrary
endpoint. It supplies no preservation theorem for (1), and hence no
unrestricted Knaster conclusion.

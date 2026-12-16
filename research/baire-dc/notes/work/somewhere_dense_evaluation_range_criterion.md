# A somewhere-dense evaluation range suffices

2 November 2026. Author derivation only; no independent review or formal
verification. This is a weaker sufficient condition for the mixed
quotient theorem, not a verification that the condition always holds.

## 1. The topological observation

Work in a ZFC model U. Let (O_i:i in L) be any family of regular open
subsets of Cantor space. Suppose X is a set of reals such that

    X subset closure(O_i) for every i in L.

Put K=closure(X). If V is a nonempty open subset of int(K), then

    V subset O_i for every i in L.                         (1)

Indeed, K subset closure(O_i), and regular openness gives
int(closure(O_i))=O_i. Thus V is a common positive lower bound for
the corresponding Cohen-algebra elements. Neither X nor any of its
points needs to be Cohen generic over a smaller model.

The same statement applies when X is the range of a continuous map
on a coded dense G_delta domain. All closures and interiors below
are computed in U.

## 2. Application to branch evaluations

Use the setup

    B=RO(R*H_full),  A=RO(H^W),  F=<A,c>,

where F/A is the specified full-support Cohen factor. R has ccc finite
powers and W satisfies coneFA_omega1(Split(R)). Let c be represented
by an R-name eta for a nice Hechler name. This name is arbitrary;
no fresh-branch representation is assumed.

Prepare an omega_1-sized candidate family for failure of precaliber
as in [the branching quotient proof](branching_forcing_criterion_for_fresh_endpoints.md),
Section 4. Thus e_alpha=(p_alpha,s,dot f_alpha) are original
B-conditions, with a common terminal stem. Each is below a rectangle
r_alpha which decides that its image refines the corresponding
member of the proposed bad family. All r_alpha lie below the
starting failure rectangle r_0.

Apply the branching construction to the bound coordinates and the
code and rank certificates of eta. It supplies a filter G in W,
branch filters H_z, continuous bound evaluations f_alpha(z), old
uniform bounds h_alpha, and an uncountable J in W such that

    p_alpha belongs to H_z for every alpha in J and every z,
    f_alpha(z)(k)<=h_alpha(k) for every z and k.

No separating requirements for a fresh real are needed here. By old
Hechler ccc choose a condition a_* which forces

    I(d)={alpha in J:(s,h_alpha) belongs to G_A}

to be uncountable. The preparation makes this compatible with the
old-Hechler part of r_0.

Now add d by the old forcing A below a_* and work in U=W[d]. The
commutation argument in
[Selected open requirements](selected_open_requirements_for_arbitrary_endpoints.md),
Section 7, gives a dense G_delta D(d) and a continuous evaluation map

    F_d:D(d) -> 2^omega.

For every z in D(d), all rows of eta_z needed to evaluate this map
are met by d. For every alpha in I(d), d obeys f_alpha(z) past s.
This is an explicit evaluation assertion; d need not be full
Hechler generic over W[z].

For each nonempty finite u subset I(d), put

    b_u=meet {e_alpha:alpha in u},

and let O_u be the regular open set representing pi_F(b_u)/G_A.
The finite projection-closure argument in Section 3 of the cited
note, with its Section 7 interpretation, gives

    F_d(z) belongs to closure(O_u) for every z in D(d).    (2)

It only uses old A-genericity, the met rows, directedness of H_z,
and the finitely many bound decisions. Consequently, with

    K_d=closure(F_d[D(d)]),

we have K_d subset closure(O_u) for every such u.

**Criterion.** If G and a_* can be chosen so that some positive old
Hechler strengthening forces int(K_d) nonempty, this candidate
family cannot witness failure of precaliber in B/G_F.

To prove the criterion, choose a nonempty basic cylinder V inside
int(K_d). Equation (1) gives V subset O_u for every finite u. Cohen
forcing below V therefore makes all the e_alpha, alpha in I(d),
positive and centered in the quotient. The singleton constraints
also put their deciding rectangles r_alpha into the generic filter.
Thus the original named conditions with these indices are centered.
Their index set I(d) already belongs to U and is uncountable there;
no index set has been added by an auxiliary parameter forcing.

The singleton constraints place V below r_0/G_A as well, so this
is a contradiction inside the original failure cone. Choosing a
cylinder and, if needed, an old A-condition deciding its finite
code makes this a positive F-condition.

If the criterion can be met for every proposed bad family and every
failure cone, F forces that B/G_F has precaliber omega_1, and hence
is Knaster. Its general availability has not been proved.

For Knaster alone, singletons and pairs suffice throughout this
argument. The required somewhere-dense range is then a sufficient
condition for the pair constraints, without any need for larger
finite meets.

## 3. What this removes from the previous sufficient condition

The earlier criterion required

    int(closure(F_d[D(d) intersect [t]])) nonempty
        for every parameter cylinder [t].

That condition makes the output of a Cohen parameter Cohen. Here
only the total range needs a somewhere-dense closure. We do not
need the selected open rows avoiding projection boundaries, because
regular openness and a common open subset of the closures already
give (1). Nor do we need to choose any particular output point.

The weakening is strict even for continuous maps on dense G_delta
domains. Let D=2^omega minus {0^omega}; its clopen pieces [0^n1]
partition D. Enumerate a countable dense set (r_n:n<omega), and
define F to be constantly r_n on [0^n1]. This map is continuous on
D and has dense total range. Its range on each piece is a singleton.
If coded in U, every output belongs to U and hence is not Cohen
over U. Nevertheless its total range has closure 2^omega, exactly
the property used in (1).

This topological example does not purport to be an actual endpoint.
It separates the two sufficient conditions.

## 4. The unresolved construction

The remaining task is to produce a branching filter for which the
total range has somewhere-dense closure on a positive old-Hechler
cone selecting the uncountable I(d). The forcing axiom and the
name-validity certificates alone have not been shown to do this.

The [delayed-endpoint example](delayed_endpoint_collapses_branch_evaluations.md)
still prevents an automatic argument: its selected valid branch
evaluations have constant total range. That example defeats those
selected evaluation systems, not every possible choice of G, and
is not a counterexample to the mixed Knaster theorem.

Thus the new condition is easier to aim for, but it is still an
unproved requirement in the repair.

## 5. Dense ranges without the common uncountable family

There is no obstruction to obtaining dense evaluated outputs if
the requirement of supporting the same uncountable family is
dropped. The following uses only ccc of R and full Cohen support
of c over A, with the rank-certified evaluation of its name.

**Lemma.** There are countably many R-filters H_j in W such that
eta_j=eta[H_j] is a valid old Hechler name for every j, and

    A forces {eta_j[d]:j<omega} is dense in 2^omega.         (3)

These are filters meeting countably many selected deciding sets,
not generic filters on R over W.

Fix a finite output string v. For every normalized old Hechler
condition a (a dense set in A), full support gives

    a meet ||v is initial in c|| > 0 in B.

Choose a normalized condition q=(p,s,dot f) below this meet.
Refine it so that its H-component extends the old condition a
and selected entries in the nice-name rows witnessing every
bit of v. The R-part can decide the finitely many row indices,
labels, and stems involved in these comparisons.

Starting below p, construct in W a descending sequence in R
meeting the countably many dense sets which decide the code and
rank certificates of eta, the coordinates of f, and those finite
witnesses. Let H be the resulting filter. The rank certificates
make eta_H a valid old H-name, and the order comparisons give

    h=(s,f[H])<=a,
    h forces_A v is initial in eta_H[d].                  (4)

The comparisons hold coordinate by coordinate, as in the
selected-open evaluation lemma. Thus conditions h with an
attached H witnessing (4) are dense in A. By ccc choose a
countable maximal antichain of them and retain their attached
filters. Repeat for each of the countably many v and enumerate
all attached filters as H_j. Every A-generic meets each of those
maximal antichains, so its evaluated outputs meet every output
cylinder. This proves (3).

This lemma does not complete the criterion. The selected H_j need
not contain p_alpha for any common uncountable collection of
indices. Their evaluations of the candidate-family bounds need
not have a common pointwise old bound. In particular, (3) cannot
be substituted for (2): it supplies the range property but not
the simultaneous finite-compatibility witnesses. The remaining
construction must achieve both requirements together.

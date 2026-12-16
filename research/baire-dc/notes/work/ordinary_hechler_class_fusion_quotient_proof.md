# A direct ordinary-Hechler proof using finite-bound classes

18 October 2026. Root mathematical derivation. No separate review yet.

The sweet-base mixed quotient theorem also has a direct proof in
ordinary Hechler forcing. The compact supports are indexed by a
stem and a fixed finite prefix of its bound. Condensation of the
clique witnesses supplies all these classes around one actual
condition. Pointwise fusion then forces a catalog-avoidance
function to dominate the ground model.

This proof avoids the change to nondecreasing Hechler forcing and
the stem-length domination lemma. Its final section isolates a
precise terminal-forcing property that would extend the argument
to further successors. That property is not proved for two full
Hechler steps here.

## Setting and normalized conditions

Work in M satisfying ZFC. Let S be a complete subalgebra of I,
with a topologically sweet dense presentation, such that S forces
I/S Knaster. Let h be an S-name for a total Borel map from Baire
space to Cantor space. Append actual full ordinary Hechler forcing
over I, with generic b. Suppose c=h(b) is forced full-support
Cohen over M. We prove

    C_c forces RO(I*H_full)/C_c Knaster.                  (1)

Write W=M[G_S] and N=W[G_(I/S)]. Use normalized Hechler conditions
(u,F), where F extends the finite stem u. Stronger means smaller:
(v,G)<=(u,F) precisely when v extends u and G>=F pointwise.
This is the ordinary forcing after normalizing the irrelevant
bound values on the stem. It includes all bounds of the model
under consideration.

For a stem u of length L, an integer n>=0, and a finite z of length
L+n extending u, define the nonempty class

    D_(u,n,z)={(u,F): F|[0,L+n)=z}.                       (2)

It is directed by pointwise maximum. The family of all indices
theta=(u,n,z) is countable and belongs to M. An index obtained
from a new bound still consists of finite integer data.

## Robust supports of finite-bound classes

In W, define S(theta,k) to consist of those length-k output
patterns epsilon that remain possible below every condition
of D_theta^W. A pattern remains possible below a condition
when an extension forces h(b)|k=epsilon.

The set S(theta,k) is nonempty. Otherwise finitely many
excluding bounds in the same class, combined by maximum,
would exclude all output patterns. Restriction onto an earlier
length is surjective, by the same finite-maximum argument.
Consequently

    K_theta={x: x|k belongs to S(theta,k) for every k}      (3)

is a nonempty compact set coded in W, with precisely these
finite patterns. For every k, some q_(theta,k) in D_theta^W
forces the length-k output to belong to S(theta,k): combine
one bound excluding each of its finitely many other patterns.

These finite patterns persist under every full new N-bound in
the same class. To verify this, fix a countable W-antichain
deciding the output prefix. Existence of a condition avoiding
all its members is analytic in its real code, which proves
old/full regularity. Existence of a bound F with the finite
prefix specified by theta which avoids every member bearing
one selected label is also analytic. If that witness does not
exist in W, it does not appear in N. Compatibility uses only
comparable stems and finitely many bound values. Old excluding
conditions retain their force, and the canonical b and old
Borel evaluation agree under the regular inclusion.

Two consequences hold in N. First, if a condition in D_theta^N
forces c into a closed coded set Z, then K_theta is contained
in Z. A contrary compact point would give a finite pattern
whose cylinder misses Z, still possible under that exact bound.
Second, if K_theta is contained in Z, the excluding condition
q_(theta,k) forces [c|k] to meet Z. It can be strengthened by
the maximum with any specified N-bound from the same class,
without changing its finite prefix. All containments here use
the full interpretations of the compact and closed codes.

## The old catalog

Suppose a failure of (1) gives the old regular-open pair matrix
from the pinned bad-quotient extraction lemma. Closing its edges
and intersecting them with its common Cohen cylinder gives
closed sets F_(alpha,beta) such that Cohen forcing has no
uncountable clique in their graph, while a positive condition
of the actual algebra forces an uncountable clique at c.
Cohen avoidance of old boundaries justifies this replacement.

Apply the pinned sweet closed-cover extraction to the countable
S-family of compact names K_theta. It gives one M-old countable
catalog (E_i) of closed nowhere-dense sets. Whenever the fixed
graph

    alpha~beta iff K_theta subset F_(alpha,beta)

has an uncountable clique in W, K_theta is contained in some
E_i. The same implication holds when that graph has a clique
in N: compact containment is absolute, and the Knaster forcing
I/S cannot add an uncountable clique to a fixed graph that had
none. The catalog is fixed before the following terminal
condition choices.

## Condensation of the actual membership witnesses

In N choose a terminal condition p_0 forcing an uncountable
clique at c. Let p<=p_0 be arbitrary. Choose membership witnesses
p_alpha<=p for uncountably many distinct clique indices and
thin them to one stem u. Write p_alpha=(u,F_alpha), L=|u|.

There is an index alpha_* whose bound F_*=F_(alpha_*) satisfies

    J_n={alpha: F_alpha|[0,L+n)=F_*|[0,L+n)}
    is uncountable for every n.                          (4)

Indeed, mark all indices in each finite-prefix class containing
only countably many indices. There are countably many finite
prefix classes in total, so only countably many indices are
marked. Any unmarked alpha_* works. This argument permits
repeated conditions. In particular p_*=(u,F_*) is an actual
membership witness and p_*<=p.

Put theta_n=(u,n,F_*|[0,L+n)). For distinct alpha,beta in J_n,
the condition (u,max(F_alpha,F_beta)) belongs to D_(theta_n)
and forces c into F_(alpha,beta). The robust-support implication
therefore gives

    K_(theta_n) subset F_(alpha,beta).

Thus J_n is a common uncountable clique across the entire
compact support K_(theta_n). The old catalog supplies an
index i_n with K_(theta_n) subset E_(i_n). All least-index
choices are internal to N. Choose a strictly increasing
sequence k_n in N with k_n>=i_n.

## Fusion forces domination

Since c is Cohen over M, define the total function

    t_c(m)=least j such that [c|j] misses
                              E_0 union ... union E_m.  (5)

It belongs to M[c] and is nondecreasing in m. Fix any g in
N intersect omega^omega, and let g_bar be its nondecreasing
pointwise majorant. For every n choose a condition

    q_n=(u,G_n) in D_(theta_n)^N

forcing [c|g_bar(k_(n+1))] to meet E_(i_n). The excluding
condition from (3), maximized with F_*, supplies it. Then

    q_n forces t_c(k_n)>g_bar(k_(n+1)).                   (6)

Define G coordinatewise as the maximum of F_* and all G_n.
This is finite at every coordinate: once L+n exceeds a fixed
coordinate, G_n agrees there with F_*. Hence q=(u,G) is a
genuine full ordinary-Hechler condition extending p_* and
every q_n. In particular q<=p, and it forces all inequalities
(6) simultaneously.

For any m>=k_0, choose n with k_n<=m<k_(n+1). Monotonicity
of t_c and g_bar gives, below q,

    t_c(m)>=t_c(k_n)>g_bar(k_(n+1))>=g(m).

Thus q forces t_c>=*g. The construction began below an
arbitrary p<=p_0. For each g, such conditions q are dense
below p_0, so p_0 itself forces t_c>=*g. Therefore p_0 forces
t_c to dominate every N-function, in particular every
M-function.

This contradicts Cohen non-domination, since (5) is defined
from c and a catalog in M. The contradiction proves (1).
The argument directly handles ordinary full bounds and
uses no equivalence with a different Hechler presentation.

Applying the already reviewed arbitrary-name capture in
`sweet_base_borel_reader_knaster_transfer.md` recovers its
unrestricted actual theorem for P_omega1*H_full and its
L_top(I) successor consequence.

## A precise sufficient condition for more terminal forcings

The same proof works with a recomputed terminal forcing T
in place of H under the following explicit hypotheses in
each W subset N as above. The output is the same W-coded
T-name in the old and full interpretations.

1. There are refining equivalence relations E_n on T in
   both models, with classes indexed by fixed countable
   old label sets. Every full class has a nonempty old
   class with that label. Each class is directed.
2. For p in T^N and any sequence q_n E_n p, there is a
   condition stronger than p and every q_n.
3. For every class and finite output length, the finite
   unavoidable pattern set computed in W persists under
   every condition of that full class in N. Old finite
   excluding conditions retain their force.

These hypotheses are meant as forced assertions about
the actual old/full presentations, not about abstract
isomorphic copies. The first and third give a countable
family of old compact supports. The indexed condensation
argument gives p_* with uncountably many witnesses in
each E_n class. Directedness puts the class support in
each chosen pair edge. The catalog follows by sweetness
of S and Knaster reflection. Hypothesis 2 supplies the
single condition forcing all inequalities (6). The rest
of the proof is unchanged.

Ordinary Hechler has these properties through its fixed
finite-bound classes. Classical sweetness of an abstract
forcing alone does not establish hypotheses 1 and 3
across recomputation: the class labels and their robust
outputs must have the specified old/full interpretation.

For two full Hechler steps, the naive fixed-pair-stem
normalization does fail. Let the first stem be empty
and let the second bound at coordinate zero be the
first generic value d_0(0). No strengthening retaining
the empty first stem can force d_0(0)<=k for any fixed
integer k, since a first-stem extension can always
choose a larger value. Thus it cannot make a second
stem beginning with k legal while keeping the first
stem unchanged. A proof for that terminal iteration
needs classes controlling the names of the later
bounds, or a different argument. No such class system
is asserted here.

## Exact inputs and status

* `topological_sweet_common_clique_closed_cover.md`:
  `033859ACB2F12F1404993F51E62A2CB973857195162F30CBEA18C2589542613A`.
  The old countable catalog over a sweet reader base.
* `coded_pair_graph_bp_obstruction.md`:
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`.
  The bad-quotient graph and positive source clique.
* `sweet_base_borel_reader_knaster_transfer.md`:
  `BCD45E4CCC602D9374F7C7CEE1367AEFAF4813671632B3B50D9498EF0DC64460`.
  Used for the stated actual arbitrary-name corollary;
  its nondecreasing terminal proof is not used above.

The finite-class supports, persistence, condensation,
fusion and sufficient terminal-class criterion are
proved in this note. They have root review only at this
stage. The previously independently reviewed mixed
theorem remains the established reference. No claim of
full consistency repair or second-successor resolution
is made.

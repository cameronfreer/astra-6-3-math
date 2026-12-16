# Compact-cover preservation at direct limits

19 October 2026. Author derivation and author check only.
No separate review or formal verification. The consistency
repair remains open.

The compact meager-cover criterion and the stronger closed-cover
criterion survive a countable dense union of complete subalgebras.
The stages need no chosen sweet presentations or coherent sweet
cores. No Knaster hypothesis on the quotients is needed for this
countable-union assertion.

At limits of uncountable cofinality, compact-name capture together
with Knaster quotients gives a second preservation assertion.
These results concern limits; they do not establish preservation
through the remaining full-Hechler or amalgamation successors.

## 1. The two cover properties

Work in a ZFC ground model M. All Boolean algebras below are
complete and ccc, with the displayed inclusions complete.
Closed and Borel sets always have their full coded interpretations.
An old matrix F=(F_(alpha,beta):alpha<beta<omega_1) of closed
Cantor sets is admissible if single-Cohen forcing forces that
the graph with edges x in F_(alpha,beta) has no uncountable
clique at its generic real x.

For a B-name K for a compact subset of Cantor space, let d_K^B
be the Boolean value of

    some uncountable T subset omega_1 satisfies
    K subset F_(alpha,beta) for all distinct alpha,beta in T.

MC(B) says that for each admissible F and compact name K there
is one M-old meager F_sigma code Z such that

    d_K^B forces K subset Z.

Define CC(B) to mean that, for each F and K, below d_K^B the
conditions forcing K into some one M-old closed nowhere-dense
set are dense. The closed set may depend on the condition.
By taking a countable maximal antichain of these conditions,
CC(B) implies MC(B). The same argument gives an old countable
catalog of closed covers for any M-countable family of names.

The retained equivalence is

    MC(B) iff K_C(B times C),                           (1)

where K_C says that every specified complete single-Cohen
subalgebra has a forced Knaster quotient. A topologically
sweet presentation implies CC(B) by the retained closed-cover
extraction theorem. Neither converse is asserted here.

## 2. Projecting a compact name to an earlier algebra

Let A be a complete subalgebra of B. Write pi_A(b) for the
least member of A above b. This projection preserves joins,
and, for a in A,

    pi_A(a meet b)=a meet pi_A(b).                      (2)

Fix a B-name K. For s in 2^{<omega}, put

    b_s=||K intersects [s] nontrivially||_B.

Define an A-name for a tree T_A by

    ||s belongs to T_A||_A=pi_A(b_s),

and let H_A=[T_A]. Since b_s=b_(s^0) join b_(s^1), join
preservation makes T_A a tree with no terminal nodes when
nonempty. Its body is an A-name for a compact set, possibly
empty. In the A-extension it is the closed hull of the
K-points possible over the entire quotient B/A.

Two facts will be used:

    B forces K subset H_A;                            (3)

    if a in A forces K subset F in B, with F an old
    closed set, then a forces H_A subset F in A.        (4)

For (3), b_s<=pi_A(b_s); a point of K therefore has all its
initial segments in the interpreted tree. For (4), whenever
[s] is disjoint from F we have a meet b_s=0. Equation (2)
gives a meet pi_A(b_s)=0. Thus below a the tree has no node
whose cylinder misses F. Closedness of F proves (4).

We will also use persistence of the statement H_A subset Z
when Z is a coded closed or F_sigma set in the A-extension.
This is inclusion of coded sets, not just of their current
points. Its failure is nonemptiness of a coded Borel set,
equivalently existence of a branch through a suitable tree
on a countable set. If that tree is well founded, its old
ordinal rank function remains a witness in any forcing
extension. An existing branch also persists. Consequently
the inclusion is absolute to the quotient extension.

## 3. Countable dense unions

**Theorem.** Suppose (A_n:n<omega) is a sequence of complete
ccc subalgebras of B and union_n A_n^+ is forcing-dense in B^+.
If every A_n satisfies MC, then B satisfies MC. If every A_n
satisfies CC, then B satisfies CC.

Nesting of the A_n is unnecessary. In particular the theorem
applies to the completion of a countable increasing direct
union with the stated complete inclusions.

Fix F,K and any positive p<=d_K^B. Choose a B-name T which
p forces to witness the common uncountable clique. There are
uncountably many ground indices alpha for which some positive
condition below p forces alpha in T. Otherwise p would force
T into one old countable set, contradicting its assertion.

For each such alpha choose a membership witness q_alpha<=p
from the dense union. Countably many stages cover the witnesses,
so there are one n and an old uncountable index set I such that
all q_alpha, alpha in I, belong to A_n. Repetitions among the
conditions cause no problem. The indices themselves are distinct.

Put H_n=H_(A_n), as defined in Section 2. For alpha<beta in I,
the condition q_alpha meet q_beta, if positive, forces both
indices into T and hence forces K subset F_(alpha,beta) in B.
By (4), the same condition in A_n forces

    H_n subset F_(alpha,beta).                         (5)

Enumerate I increasingly as (alpha_eta:eta<omega_1). In A_n set

    w_xi=join {q_(alpha_eta):xi<=eta<omega_1}.

These are positive and decreasing. The ccc implies that this
omega_1-sequence is eventually constant: otherwise an omega_1
sequence of strict drops supplies an uncountable antichain of
positive differences. Write v>0 for the eventual constant.
Completeness of A_n in B gives v<=p, even when p is not in A_n.

For every xi, v<=w_xi. Therefore v forces in A_n that

    J={alpha_eta:q_(alpha_eta) belongs to the generic filter}

is unbounded in omega_1. A generic filter meets the old maximal
antichain refining each tail join, so it contains a witness
from every tail. The ccc preserves omega_1, and J is uncountable.
If two witnesses belong to the filter, so does their meet.
Equation (5) now shows

    v<=d_(H_n)^(A_n).                                 (6)

For the CC assertion, apply CC(A_n) below v. There are a positive
a<=v and an old closed nowhere-dense Z with a forcing H_n subset Z
in A_n. This inclusion persists in B. By (3), a forces K subset Z
in B, and a<=p. Since p was arbitrary, this proves CC(B).

For the MC assertion, construct H_n for every n before choosing
p. Apply MC(A_n) to obtain in M one old meager F_sigma Z_n covering
H_n on its A_n common-clique region. Let Z=union_n Z_n, with its
M-old meager F_sigma code. The v from (6) forces H_n subset Z_n
in A_n and hence in B. By (3), v forces K subset Z. Such v exist
below every positive p<=d_K^B. Therefore d_K^B forces K subset Z,
which proves MC(B).

This proof reflects a clique only after placing its membership
witnesses in one complete stage and replacing K by its projected
closed hull. It does not claim that an arbitrary quotient reflects
cliques for a previously fixed graph.

## 4. Uncountable cofinality with Knaster quotients

**Theorem.** Let lambda be a limit ordinal of uncountable
cofinality. Suppose (B_alpha:alpha<lambda) is increasing with
complete inclusions into B, its union is forcing-dense in B,
and each B_alpha forces B/B_alpha Knaster. If every B_alpha has
MC, then B has MC. The same assertion holds for CC.

Every countable family of Boolean values in B belongs to one
B_alpha. Indeed, represent each value by a maximal antichain
of elements of the dense union below it. The ccc makes the
antichains countable. Uncountable cofinality bounds all their
stage indices at one alpha, and completeness computes their
joins in B_alpha. It follows that each compact name K can be
represented by a B_alpha-name, using its countable tree code.

In the B_alpha-extension form the graph on omega_1 with edge

    alpha'~beta' iff K subset F_(alpha',beta').

The relation is unchanged by further forcing, by coded closed
inclusion absoluteness. A Knaster forcing cannot add an
uncountable clique to a fixed graph with no such clique: choose
membership witnesses for uncountably many distinct vertices;
an uncountable pairwise compatible subfamily witnesses an old
clique. An existing uncountable clique persists under the ccc.
Thus the complete inclusion identifies

    d_K^B=d_K^(B_alpha).                              (7)

MC(B_alpha) supplies one old cover on this region. Its inclusion
persists in B and (7) proves MC(B).

For CC, take any positive p<=d_K^B and project it to B_alpha.
Then 0<pi_(B_alpha)(p)<=d_K^(B_alpha). Apply CC(B_alpha) to find
a positive a below this projection which forces an old closed
nowhere-dense cover of K. Equation (2) gives

    pi_(B_alpha)(a meet p)=a>0.

Consequently a meet p is the required positive strengthening
of p in B. This proves density, and hence CC(B).

At countable cofinality one instead uses a countable cofinal
subchain and Section 3. Its proof does not assume that K is
named at a bounded stage. This is why the two limit cases use
different arguments.

## 5. Consequences and remaining scope

By (1), Section 3 gives the quotient preservation statement

    if every A_n times C has all specified Cohen quotients
    Knaster, and union_n A_n^+ is dense in B^+, then
    every specified Cohen quotient of B times C is Knaster.

This includes Cohen embeddings whose generating names use
unboundedly many of the countable stages. If a stage absorbs
an independent Cohen factor, K_C(A_n) suffices for its hypothesis.
The fresh-factor condition cannot simply be omitted in general.

For a finite-support construction whose complete stages satisfy
MC and whose required quotients are forced Knaster, the stated
dense-union limit stages now preserve MC. The same conditional
statement holds for CC. Countable-cofinality limits need neither
the quotient hypothesis nor a coherent choice of sweet cores.

This isolates a preservation task at successors. We have not
proved that MC survives a full Hechler successor or the required
general Cohen amalgamations. We have not proved CC for the whole
mixed algebra from its MC property. Also, the complete-inclusion
and density hypotheses cannot be replaced by mere complete
generation or by an unchecked union of old forcing presentations.
The full relative-base construction for Shelah's repair is open.

## Frozen inputs

The countable-union argument is proved above. Its interpretation
uses these unchanged source notes:

* `compact_meager_capture_and_cohen_quotients.md`, equivalence (1):
  `F0E5736A4A30C50F06E5CC552F5FAD09EBA3E6EA873486CE07D171FC72D0E599`.
* `topological_sweet_common_clique_closed_cover.md`, sweet CC input:
  `033859ACB2F12F1404993F51E62A2CB973857195162F30CBEA18C2589542613A`.
* `coded_pair_graph_bp_obstruction.md`, prior tail-join and
  Knaster graph lemmas, also proved in the needed forms above:
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`.

# Quotients over countably dense preterminal factors

2 November 2026. Author derivation and author check only. No independent
review or formal verification. The arbitrary mixed quotient and the
full repair of Shelah's result remain open.

The comparison argument handles an entire intermediate algebra, not
just a particular sampler. Every complete first-stage factor having a
countable dense subset persists in all sufficiently large first-stage
comparisons. Appending full Hechler forcing to that factor gives an
intermediate algebra over which the original two-Hechler quotient has
precaliber omega_1. The same holds over every complete subalgebra of
that intermediate algebra.

There is also a limitation. A relative Cohen endpoint obtained from a
fresh branch coding the first dominating real belongs to none of these
intermediate algebras. Thus the new theorem does not give a universal
representation theorem for relative Cohen endpoints.

## 1. Setup and theorem

Work in a ZFC ground W satisfying

    b^W>omega_1 and cov(M)^W>omega_1.                    (1)

Use ordinary Hechler forcing with unrestricted stems. Let

    P=RO(H_a^W),
    B=RO(P*H_d^full),
    A=RO(H_d^W) <=_c B.

Let E<=_c P be a specified complete Boolean subalgebra with a countable
dense subset. In particular E can be any specified complete Cohen factor
of the first Hechler forcing. Let

    T_E=RO(E*H_d^full).

Here full means full in the E-extension. The specified old/full Hechler
embedding gives T_E<=_c B, retaining the E-generic and the same d.

**Theorem 1.** If F<=_c T_E, then

    F forces B/G_F has precaliber omega_1.               (2)

In particular T_E forces B/G_(T_E) has precaliber omega_1.

Consequently, suppose a specified full-support mixed Cohen endpoint c
has a name in T_E, so c is read from d using a Borel code in the
E-extension. Then its exact factor F=<A,c> has a precaliber omega_1
quotient. This includes all new quotient families and arbitrary full
terminal bound names. No particular formula for the reader is required.

We use the selected-diagram and quotient-transfer results in
[Cohen persistence in countably dense first-stage comparisons](cohen_persistence_in_countably_dense_first_stage_comparisons.md),
SHA-256 `6F051BEEC9A6F492BB69C41E3E9ABB88B222D6A619FA7E61A02CC6D646994756`.
For g in W put

    R_g={(s,f) in H^W:f<=*g},
    S_g=RO(R_g*H_full).

Under (1), S_g has indexed caliber (omega_1,omega_1), called strong
caliber below. This follows from
[Cohen preservation of bounding](cohen_preserves_bounding_above_meager_additivity.md),
SHA-256 `179D38FA818E2EAC0D721AED3D3A959E6D12CC62F2A6C03EDA0084C1E971E876`.
Neither R_g<=_c P nor S_g<=_c B is asserted.

## 2. A countably dense first-stage factor persists completely

**Lemma 2.** For each E as above there is g_E in W such that for every
g>=*g_E there is a complete embedding

    j_g:E -> RO(R_g).

For every basic r in R_g, this embedding preserves its E-projection:

    pi_(j_g[E])^(RO(R_g))(r)=j_g(pi_E^P(r)).              (3)

The lemma holds in ZFC, without (1).

**Proof.** Choose a countable Boolean subalgebra K of E which is dense
in E. For every k in K choose a countable antichain C_k of basic
H-conditions with join k in P. Choose C_0 empty. Take g_E eventually
above every bound occurring in these countably many antichains.

For g>=*g_E every member of every C_k belongs to R_g. The antichains
C_k union C_(not k) remain maximal there. Indeed they are maximal in
H, and compatibility of two conditions already in R_g is the same in
H and R_g: a legal common stem and the maximum of their bounds give
a common extension still having bound <=*g.

Set j_g(k)=join_(q in C_k) q, with the join taken in RO(R_g).
Finite compatibility preservation, also for finite tuples, gives an
injective Boolean homomorphism on K. For example a positive meet of
three images of incompatible original Boolean requirements would give
compatible basic representatives from their three antichains, contrary
to their original incompatibility. The retained complement antichains
give complements and the unit.

For every r in R_g and k in K,

    r meet k > 0 in P  iff  r meet j_g(k) > 0 in RO(R_g). (4)

Both assertions mean that r is compatible with a member of C_k, and
that compatibility is unchanged.

To prove regularity, let L be any maximal antichain in K and fix
r in R_g. In P, choose nonzero k in K below pi_E(r). Choose l in L
compatible with k, and nonzero m in K below k meet l. Since
m<=pi_E(r), the meet r meet m is positive in P. Equation (4) makes
r compatible with j_g(m), hence with j_g(l), in R_g. Thus the image
of every maximal K-antichain is predense in R_g. The map extends to
a complete embedding of the completion E.

The two sides of (3) have the same compatibility pattern with the dense
subalgebra j_g[K], by (4). They are therefore equal. This proves (3).

This is preservation of the entire chosen factor E. It does not say
that all maximal H-antichains have been retained in R_g.

## 3. Appending the shared full terminal forcing

Factor P over E and R_g over j_g[E]. In either resulting extension,
old Hechler forcing as computed in W[G_E] embeds completely into full
Hechler forcing over the larger first-stage model. It retains d.
Consequently there are specified complete embeddings

    T_E -> B,              J_g:T_E -> S_g,               (5)

for every g>=*g_E, agreeing on E and on the old terminal coordinates.

This is the usual old/full Hechler embedding, recorded in
[the retained rank audit](independent_bounding_audit.md),
SHA-256 `6012F88A707A33330E5A8756D8FB90E19E83041824E3B616352CD021B20A6F23`.
No preservation theorem for the arbitrary quotient P/E is needed here.
The complete embeddings of the old terminal forcing suffice.

We also need to align (5) with the small Boolean diagrams used by the
comparison argument. Every element of T_E is a countable Boolean
expression in the following fixed countable collection:

    k in K, and the values ||d(n)=m|| for n,m<omega.       (6)

Here is a direct verification. An E-name for a bound f can use
countable K-antichains for every integer coordinate. Thus the values
||f(n)=m|| are countable joins of K-elements. For a dense two-step
condition (k,s,f_dot), membership in its generic filter says that
k belongs to the E-generic, d extends s, and

    for all n>=|s|, d(n)>=f_dot(n).

Each inequality is the countable join over m of
||f_dot(n)=m|| meet ||d(n)>=m||. Hence the condition's value is a
countable Boolean expression in (6). T_E is ccc, so any element of it
is the join of countably many such dense conditions and has the same
kind of expression.

Suppose at most omega_1 specified elements of T_E are included in a
small Boolean diagram in B. Add all the subexpressions in their chosen
representations, together with their countable-join identities. Also
add the identities k=join C_k and countable old-terminal decompositions
of every coordinate value in (6). There are still only omega_1 many
elements and designated identities.

Lemma 2 of the retained comparison criterion gives, for all sufficiently
large g, an injective Boolean map phi_g on this enlarged small diagram,
preserving the designated joins and normalized conditions. On K it
agrees with j_g by the identities k=join C_k. It agrees on terminal
coordinates by their old-terminal decompositions. Induction through
each chosen countable expression therefore gives

    phi_g(b)=J_g(b)                                      (7)

for every selected b in T_E. This alignment is needed; the existence
of the complete embedding J_g alone would not identify the two maps.

## 4. Transferring arbitrary quotient families

Fix F<=_c T_E and an F-condition a_0 forcing an omega_1-indexed family
of positive conditions in B/G_F. For each index alpha choose a deciding
condition a_alpha<=a_0 in F and an old B-representative b_alpha, as in
the quotient-transfer argument of the retained criterion. Put

    x_alpha=a_alpha meet b_alpha > 0.

For each finite nonempty u subset omega_1 put

    p_u=pi_F(meet_(alpha in u) x_alpha).

Build a Boolean diagram of size at most omega_1 containing these
elements and their finite meets. In particular its selected F-elements
include every a_alpha and p_u. Enlarge the diagram using Section 3 for
these F-elements, which belong to T_E. Choose g large enough for its
selected antichains, designated countable joins, and (7) to be retained.

Strong caliber of S_g gives an uncountable ground J subset omega_1 and
r>0 in S_g below every phi_g(x_alpha), alpha in J. Since
x_alpha<=a_alpha and meet_(alpha in u) x_alpha<=p_u, we have

    r<=J_g(a_alpha) for alpha in J,
    r<=J_g(p_u) for every finite nonempty u subset J.

Project r to the complete subalgebra J_g[F] and pull that positive
projection back through J_g. The resulting h>0 in F satisfies

    h<=a_alpha for alpha in J,
    h<=p_u for every finite nonempty u subset J.

Thus h forces that the selected representatives survive and that all
their finite meets survive. It forces an uncountable centered subfamily
of the original named family. Also h<=a_0. The construction works below
every a_0, proving Theorem 1.

The common lower bound r belongs to S_g. The argument produces common
F-support for finite original meets, not a common B-lower bound for the
uncountable family. The conclusion is precaliber, not strong caliber
of the original mixed quotient.

## 5. Consequence for arbitrary readers coded by a first Cohen factor

Let E be any specified complete Cohen factor of P, with generic e.
Take any fixed T_E-name c for a real. Equivalently choose a total
W-coded Borel reader of (e,d), using a Borel totalization off the
generic inputs. Suppose B forces c Cohen over W[d] with full support.

The complete inclusion T_E<=_c B reflects this genericity and support
to T_E: a positive failure for an old A-name for a dense open set, or
a zero rectangle, would be preserved in B. Therefore F=<A,c> is a
complete subalgebra of T_E, and Theorem 1 applies.

This covers the distinct-value sampler of the preceding note and all
other relative Cohen readers with such a specified code. It does not
require the first Cohen factor to split off as a product in P, nor any
continuity or finite sampling assumption on the Borel reader.

### Sampling from an arbitrary first Cohen factor

The genericity assertion for the distinct-value sampler also extends
to an arbitrary first Cohen factor. The following finite-choice
argument removes the product assumption in the earlier proof.

Let P_0 be any complete forcing algebra with a specified complete
Cohen factor C_e, and let p>0. Suppose F is a finite set of e-coordinates
such that every assignment epsilon on F is compatible with p. For
finitely many P_0-names m_i for integers, there are q<=p, integer bounds
M_i, and L<omega such that

    q forces m_i<=M_i for every i,
    every assignment on F union Z is compatible with q
    whenever Z is a finite subset of [L,omega).           (FC)

Increase L past F. For each epsilon on F, choose a positive refinement
p_epsilon<=p meet ||e on F=epsilon|| deciding all m_i. Choose a Cohen
cylinder t_epsilon below its C_e-projection, long enough to specify F.
Replace p_epsilon by its meet with this cylinder, so its projection is
exactly that cylinder. Take q to be the finite Boolean join of these
refinements, M_i the maximum of their decisions, and L above all their
cylinder lengths. Every assignment on Z is compatible with the selected
cylinder for its prescribed epsilon. This proves (FC).

The finite join is a legitimate first-stage condition in the Boolean
completion. It need not be one basic condition of a preferred dense
presentation. No claim is made that the factors of P_0 form a product.

Append full H over the P_0-extension. Let d# list distinct terminal
values in first-occurrence order. Then

    c(j)=e(d#(j))                                        (S)

is Cohen over W[d]. Here is the modification of the rank proof. Start
with a terminal stem s and decide its finitely many sampled e-bits,
giving sigma. For the old dense set of terminal conditions forcing some
extension of sigma into a specified old dense Cohen set, minimize the
ordinary finite-partial-function rank over pairs (p,t). Require that
t extends s and respects the original named terminal bound; require
new values to avoid range(s); and require every assignment on
F=range(t) minus range(s) to be compatible with p.

At positive rank, use (FC) for the finitely many new-coordinate bound
names. Choose a rank witness whose new values exceed those bounds and
L and avoid range(t). Coordinatewise injectivity excludes only finitely
many witness indices. The enlarged protected set still admits every
assignment by (FC), contradicting minimality of the rank.

At rank zero the old terminal condition supplies a word v extending
sigma. Assign the protected bits to match v by taking a positive meet
with the required finite e-cylinder. All earlier terminal inequalities
remain forced. If v needs further output bits, apply (FC) with F empty
to bound the next terminal requirement while retaining both choices at
every sufficiently large fresh e-coordinate, and append such a value.
This forces a prefix in the prescribed dense set. The old/full Hechler
embedding preserves its decision, proving Cohen genericity over W[d].

Full support of (S) follows by prescribing finitely many e-bits for
any fixed old terminal stem and desired output word, appending fresh
terminal values if necessary. Thus for P_0=P and any first Cohen factor
E=C_e, Theorem 1 proves the exact quotient for (S) has precaliber.
The factor E need not be the parity factor of the first real.

## 6. Relative Cohen endpoints need not have such a code

The restriction in Section 5 cannot be removed by asserting that every
relative Cohen endpoint has a code over some first-stage factor with a
countable dense subset.

Fix an old continuous injection j:omega^omega->2^omega with Borel
inverse on its image, and set x=j(a). Fix an old injection
v:2^<omega->omega. In W[a] let

    X_x={v(x restricted to n):n<omega},
    label(v(x restricted to n))=n mod 2.

Let u be the sequence of these labels at d's successive visits to X_x.
Both label fibers are infinite, so u is total after full terminal H.

**Lemma 3.** If W_0 subset N are transitive ZFC models, x in 2^omega
belongs to N but not W_0, and d is full H-generic over N, then this
label sequence u is Cohen over W_0[d].

**Proof.** We verify the simultaneous avoidance hypothesis of Lemma 1
in [the finite-slalom note](finite_slalom_readers_above_the_first_hechler_real.md),
SHA-256 `19D4D8C293D51BB78F39520B53706D5231635AC9C910E2A14D05E656261B8365`.
Given finitely many old injections z_i:omega->omega, successively thin
their common index set in W_0. For one coordinate, either infinitely
many values are outside the image of v, or decode its values as distinct
finite binary strings. Infinite Ramsey thinning in W_0 makes these
strings pairwise incomparable or makes them a chain. An incomparable
family meets the branch x in at most one node. An infinite old chain
has an old union y in 2^omega, and y differs from x, so it meets the
branch x only finitely. Repeat for the finitely many coordinates.

On the resulting old infinite index set, each coordinate hits X_x only
finitely. Thus infinitely many indices simultaneously avoid X_x. The
avoidance lemma gives Cohen genericity over W_0[d].

Now fix any ground specified E<=_c P with a countable dense subset.
Its generic extension adds no function dominating all of W. To verify
this, enumerate a countable dense set of conditions, repeating each
infinitely. For any name f for an integer function, strengthen the nth
condition to decide f(n), and choose a ground value above that decision.
This gives a ground function whose failures of domination by f occur
densely at arbitrarily late coordinates. This also handles atomic E.

The first real a does dominate every ground function. Consequently
a, and hence x, is not in W[G_E]. Apply Lemma 3 with

    W_0=W[G_E],       N=W[a].

It follows that

    B forces u Cohen over W[G_E][d].                     (8)

In particular u does not belong to W[G_E][d]. Therefore its specified
factor F_x=<A,u> cannot be contained in T_E for any such E. More strongly,
no positive B-condition can identify u with a T_E-name for a real.

The raw label presentation need not be assumed to have every
old-terminal/Cohen rectangle positive. This does not weaken the factor
obstruction. Since u is Cohen over W[d], the quotient F_x/A is a
nonzero restriction of the Cohen algebra in the A-extension. It is
atomless with a countable dense subset, hence isomorphic there to the
Cohen algebra. Choose an A-name for such an isomorphism. It gives a
full-support relative Cohen generator u* with

    <A,u*>_complete=F_x.

Changing to u* does not change the noncontainment of F_x in any T_E.
Thus this is an obstruction for actual full-support relative Cohen
factors, not merely for absolute Cohen reals or for a poor choice of
their presentations.

## 7. Effect on the repair

Theorem 1 proves the quotient property for all factors inside T_E,
including arbitrary Borel endpoint readers over any first-stage Cohen
factor. The proof uses complete preservation of E and small-diagram
agreement, so it avoids trying to retain all mixed Cohen tests one by
one.

Lemma 3 and (8) rule out a universal reduction to this class while
keeping the specified terminal real fixed. They do not give a bad
Knaster quotient. Fresh-branch endpoints belong to the separately
studied positive classes; their quotient analysis uses those arguments.

The unrestricted mixed quotient and the endpoint coverage needed for
the all-Baire-property model are still unproved. The full objective
remains the consistency repair of Shelah's claimed result.

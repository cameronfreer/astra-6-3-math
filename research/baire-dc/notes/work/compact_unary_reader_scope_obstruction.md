# The compact unary reader class excludes terminal Cohen factors

18 October 2026. Author-complete; submitted for independent review.

A continuous Cantor map applied to the unary code of a full
Hechler real never gives a Cohen real over the entire preterminal
model. It can still give a Cohen real over an earlier ground model,
as the generic-homeomorphism examples show. This distinction is
an obstruction to reducing arbitrary mixed readers to that class.

## A direct obstruction over the preterminal model

Work in a model N of ZFC. Let b be its ordinary Hechler real,
let H:2^omega -> 2^omega be continuous with a code in N, and put

    m(b)=1^(b(0)+1)0 1^(b(1)+1)0 ...,
    d_u=m(u) concatenated with 1^omega,
    c=H(m(b)).

**Proposition.** No positive Hechler condition forces c to be
Cohen over N.

For r<omega define in N

    A_r={d_u:|u|<=r},    Z_r=H[A_r].                         (1)

The set A_r is countable compact. It is the continuous image of
(omega+1)^r obtained by reading the finite run lengths until the
first infinite coordinate and then writing an infinite one tail.
Thus Z_r is countable compact, hence closed nowhere dense in
Cantor space. All these sets and their codes belong to N.

Choose in N a uniform modulus mu for H: agreement on the first
mu(t) input bits implies agreement on the first t output bits.
If c were Cohen over N, it would avoid every Z_r. In N[c] define
t_r to be the least integer such that

    [c restricted to t_r] intersect Z_r is empty.            (2)

For r>=1 the unary input m(b) agrees with d_(b restricted to r)
for the first

    S_r=sum_{i<r}(b(i)+2)

bits. The latter anchor belongs to A_r. Consequently

    S_r < mu(t_r),                                         (3)

since the reverse inequality would put H(d_(b restricted to r))
in the cylinder in (2). Therefore the real in N[c] defined by

    g(n)=mu(t_(n+1))

pointwise dominates b. Because b dominates every function in N,
the real g dominates every function in N as well.

Cohen forcing adds no dominating real. Here is the elementary
countable-forcing proof of the needed fact. Given a Cohen name
dot g in N, assign infinitely many integers to each finite Cohen
condition p. At each assigned n choose q<=p deciding dot g(n),
and set a ground function f(n) larger than that decided value.
Below every p and above every integer threshold, one such q
forces dot g(n)<f(n). Thus Cohen forcing forces infinitely many
violations of f<=dot g. This contradicts (3).

The same argument works below any proposed positive Hechler
condition: b still dominates N, and a real Cohen over N must
satisfy all statements forced by its countable Cohen forcing.
This proves the proposition.

Continuity of H and its compact domain are used in the common
modulus and in the closed countable images (1). Injectivity or
surjectivity of H is not required.

There is a stronger dichotomy. Either c already belongs to N,
or N[c] contains a real which pointwise dominates b and hence
eventually dominates every function in N. Indeed, the explicit
compact sets A_r acquire no new points in a forcing extension:
each member is an anchor with a finite sequence of integer run
lengths. Their continuous images Z_r likewise consist entirely
of the listed N-points H(d_u). Thus c not in N implies that c
avoids every Z_r, without a Cohen hypothesis. The choices (2)
and the argument (3) then give the same g in N[c]. This does
not assert that c itself is a dominating function or that c
recovers b.

## Exact boundary condition for a continuous Baire reader

Let h:omega^omega -> 2^omega be continuous in the ordinary product
topologies, with a code in N. Write

    E=closure(m[omega^omega]) in 2^omega.

Explicitly, E consists of the binary sequences beginning with one
and having no adjacent zeros. The points of E outside m[omega^omega]
are exactly the anchors d_u. The map m is a homeomorphism from
Baire space onto the points of E having infinitely many zeros.

The following conditions are equivalent.

1. There is an N-coded continuous H:2^omega -> 2^omega such that
   h=H composed with m.
2. For every finite integer stem u and every k<omega there are
   n<omega and s in 2^k such that

       z extends u and z(|u|)>=n implies h(z)|k=s,           (4)

   uniformly over every remaining tail of z.

Necessity follows from continuity at d_u. The inputs m(z) with
the stated prefix and increasingly large next digit converge
uniformly over their tails to d_u.

For sufficiency, the eventual strings in (4) are unique and
coherent as k increases. Define H_E(d_u) by these strings and
define H_E(m(z))=h(z). Condition (4) gives continuity at each
anchor. At a point m(z), continuity of h gives a finite stem u
on which each prescribed finite output is constant. All anchors
in the relative cylinder [m(u)] intersect E are limits of inputs
extending u and have the same prescribed output. Thus H_E is
continuous at these points as well.

Finally H_E extends to a continuous map on all Cantor space.
For each output bit, its two inverse images in E are disjoint
compact sets. Separate them by an ambient clopen set and use
that set as the inverse image of one for the extended bit.
The coordinatewise extensions give the required continuous H.
All choices can be made in N.

Thus ordinary continuity on Baire space alone is insufficient.
The missing requirement is precisely uniform convergence at
each added unary boundary point, expressed by (4).

## Terminal parity is an explicit excluded positive case

For the continuous Baire-space reader

    h(z)(n)=z(n) mod 2,

condition (4) fails already at the empty stem and k=1. Arbitrarily
large even and odd next entries give different first output bits.
The terminal parity e=b mod 2 is nevertheless full-support Cohen
over N. Under any Hechler condition, every finite parity extension
can be realized by choosing sufficiently large new entries.
The usual dense-open argument then proves Cohen genericity.

The proposition gives a stronger conclusion than failure of a
pointwise representation. There is no continuous N-coded Cantor
map H for which

    e=H(m(b))

is forced on any positive Hechler cone. Changing a reader on a
Hechler-null set therefore cannot supply this representation.

The same obstruction can be seen in the exact robust supports.
At a stem v, terminal parity has robust support

    {x in 2^omega:x restricted to |v|=v mod 2}.

Every future parity pattern remains possible under every full
bound. In contrast, continuity of any fixed H gives the singleton
robust support {H(d_v)} for H(m(b)). Equality of forcing names
on a cone would make their finite robust spectra agree on every
admissible stem there, which is impossible.

## Old recoding of the same Cohen factor does not remove the gap

Let M be the original ground model, N a preterminal extension,
and e the terminal parity real, Cohen over N. Suppose an M-old
recoding of the specified parity Cohen algebra gives a standard
Cohen real e'. Then e' is still Cohen over N. In particular this
holds for an M-old Boolean automorphism or isomorphism of that
Cohen factor with the standard Cohen algebra.

For precision, regard the recoding as an M-old Cohen-forcing name
which M forces to be Cohen. Its countable digit-deciding antichain
code is unchanged in N. If N had a condition forcing that decoded
name into a new closed nowhere-dense tree, the existence of that
condition and tree would be analytic in the old antichain code.
Analytic absoluteness would give the same witnesses in M, contrary
to its being a Cohen name there. This is the old-name preservation
argument in the retained quotient note, specialized to the
countable Cohen forcing. Thus the recoded real remains Cohen
over the entire N.

The proposition therefore excludes a continuous unary
representation of e' on any positive terminal cone as well.
This claim concerns old recodings retaining the specified factor;
it makes no assertion about arbitrary changes of the ambient
forcing decomposition or about adding further factors.

## Consequence for the proposed mixed quotient theorem

Consider an initial Cohen factor C_a with a Knaster remainder,
and a C_a-name H_a for a continuous Cantor map. A theorem proving
Knaster of B/C_c for the already-Cohen ground-model reader

    c=H_a(m(b))

would cover a substantial mixed class. The proposition shows
that every such c fails to be Cohen over the entire preterminal
model N, even when it is Cohen over M. This is consistent with
the reviewed mixed generic-homeomorphism examples.

It also proves that this class does not contain all continuous
Baire readers, even after old recoding of their Cohen factors.
Terminal-only Cohen factors have a separate positive quotient
theorem, so their exclusion is not a new counterexample to
Knaster. It is a concrete obstruction to claiming that the
continuous unary theorem by itself resolves arbitrary mixed
readers. No covering dichotomy for the excluded readers has
been proved here, and no reduction of the unrestricted repair
problem to this continuous class is asserted.

## Retained input and proof status

The elementary compactness, modulus, boundary-extension, and
non-domination arguments are proved above. The old recoding
paragraph uses the analytic old-name argument from
`cohen_quotient_repair.md`, SHA-256
`01D35886DE179B7339FBCFB396E88736962206F0EBF67EA3CC399DC634B03368`.

This note does not depend on the proposed general continuous
unary Knaster theorem being proved. It establishes its stated
representation boundary. No formal verification is claimed.

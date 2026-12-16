# Sequential slalom readers and failure at the countable limit

2 November 2026. Author derivation and author check only. No independent
review or formal verification. The arbitrary mixed Cohen quotient and
the repair of Shelah's result remain open.

There is an increasing sequence of actual relative Cohen factors in the
two-Hechler algebra whose complete closure is the whole algebra. Under
the preparation assumptions, every finite factor has a precaliber
omega_1 quotient. Each successive factor adds another Cohen real.
Nevertheless, their direct union is not regular in the ambient algebra.
An explicit countable maximal antichain witnesses this failure.

The construction also gives one good relative Cohen reader which is new
over every factor in the sequence. Thus finite containment and complete
generation are different requirements even within this positive class.

## 1. Setup and retained inputs

Work in a ZFC ground W. Set

    P=RO(H_a^W),    B=RO(P*H_d^full),    A=RO(H_d^W).

The specified complete embedding of A retains d. Conditions of ordinary
Hechler forcing have unrestricted finite stems; stronger conditions are
smaller. For g in W intersect omega^omega set

    R_g={(s,f) in H^W:f<=*g},    S_g=RO(R_g*H_full).

The quotient conclusions below assume

    b^W>omega_1 and cov(M)^W>omega_1.                    (1)

The genericity, coding and nonregularity statements do not require (1).
We use the following frozen local inputs.

* [Finite slalom readers](finite_slalom_readers_above_the_first_hechler_real.md),
  Sections 2--5. Its avoidance argument works in H and every R_g, and
  its rank argument gives a relative Cohen reader after the full H step.
  SHA-256 `19D4D8C293D51BB78F39520B53706D5231635AC9C910E2A14D05E656261B8365`.
* [The comparison criterion](cohen_persistence_in_countably_dense_first_stage_comparisons.md),
  Lemma 1 and Theorem 3. Selected countably many name antichains have a
  common comparison threshold. Under (1), cofinal Cohen persistence
  implies precaliber omega_1 for the specified mixed quotient.
  SHA-256 `6F051BEEC9A6F492BB69C41E3E9ABB88B222D6A619FA7E61A02CC6D646994756`.

Section 2 records the extension of the slalom argument needed here.
No unproved closure assertion about countable Cohen families is used.

## 2. Labels may depend on the output position

Let W subset N be transitive ZFC models, and let X subset omega in N
satisfy the following avoidance property:

    For every finite tuple of old injections z_i:omega->omega,
    infinitely many k have z_i(k) outside X for every i. (2)

Fix in W a sequence of finite alphabets L_j, each of size at least two.
In N let lambda_j:X->L_j, for j<omega, have infinite fibers. For d full
Hechler generic over N, enumerate its X-visit positions as k_j and set

    z(j)=lambda_j(d(k_j)).                              (3)

**Lemma 1.** The point z is Cohen in the product space product_j L_j
over W[d].

Fix an old H-name D for a dense open set of finite product strings.
For each finite product string sigma, the old Hechler set

    E_sigma={p: p forces some u extending sigma into D}

is dense. Use its ordinary-Hechler rank from the retained slalom proof.
The rank input is the finite-partial-function formulation on printed
page 5 of [Brendle, Judah and Shelah](https://arxiv.org/pdf/math/9211202).

Start with a full N-condition (s,h). Let sigma be its current output
word, using lambda_j at the j-th visit. Descend to rank zero through
finite partial extensions of s which obey h and introduce no X-visit.
Property (2) provides the simultaneous misses at each positive-rank
step; injectivity removes the finitely many violations of h. The
least-rank argument therefore gives a rank-zero initial-segment stem t.

An old condition with stem t forces some u extending sigma into D.
Merge its bound with h. No new visit was made, so the output word is
still sigma. At each remaining position j of u, choose an X-value in
lambda_j's required fiber above the current Hechler lower bound. That
fiber is infinite. Appending these finitely many visits forces z to
extend u and meet D. This is dense below every full N-condition.
The old/full embedding preserves the old decision about D, proving
the lemma. Dense extensions also ensure infinitely many visits.

The proof never requires the different lambda_j to agree. The output
position stays fixed throughout the rank descent because it adds no
visits.

**Lemma 2.** Suppose N=W[a], where a is H- or R_g-generic over W.
Let e:omega times omega->omega be an old injection. Let T in N have
finite sections T_n, with k>=a(n) for every k in T_n. Then X=e[T]
satisfies (2).

This includes injections e which are not onto. Given an old injection
z_i, first thin an old infinite index set so that its values are all
outside range(e), or all inside. The former case already avoids X.
For the latter case write e^(-1)(z_i(k))=(r_i(k),v_i(k)), and thin so
that r_i is constant or injective. Do this successively for the finitely
many i. Constant rows contribute only finitely many hits, since their
v_i-values are distinct and the section T_n is finite. For injective
rows, the requirements to have, for some arbitrarily large k,

    a(r_i(k))>v_i(k) for all the injective-row indices i

are dense in both H and R_g. Choose the finitely many rows beyond the
current stem, assign sufficiently large entries and keep the old bound.
This proves (2), exactly as in Section 3 of the slalom input.

**Theorem 3.** In the setting of Lemma 2, suppose fixed P-names T and
lambda_j are forced to satisfy its hypotheses and those of Lemma 1.
Then (3) is full-support Cohen over W[d]. Under (1), for

    F_z=<A,z>_complete,

F_z forces B/G_(F_z) to have precaliber omega_1.

For full support, take any old terminal condition (s,f) and any finite
product word u. There are only finitely many decoded pairs (n,k) whose
e-values occur in s. Choose a positive first-stage condition forcing
a(n)>k for all those pairs. The stem s then has no X-hit. Append X-values
spelling u under the successive lambda_j, above the terminal bounds.
This gives positive value to every old-terminal/product-Cohen rectangle.
The same proof works in R_g.

For persistence, preserve all first-stage deciding antichains for the
canonical a, the membership of T and the lambda_j. Also preserve a name bounding each
finite section and names for arbitrarily large witnesses in every label
fiber. This is countable data. Beyond one g_0 the finite certificate
checks remain true in R_g, by the selected-antichain argument. Lemmas 1
and 2 give semantic Cohen genericity on all of S_g for every g>=*g_0.

Choose output-deciding B-antichains whose terminal stems already contain
enough visits and whose first conditions decide all membership and
label tests for those finite stems. Preserve their maximality using
Lemma 1 of the comparison criterion. After enlarging g_0, their
reinterpretations agree with the semantic reader (3). An old
homeomorphism from product_j L_j to Cantor space makes this precisely
the criterion's Cohen-persistence hypothesis. Its Theorem 3 proves
the quotient conclusion, including newly named quotient families.

## 3. An integer trace that codes the first Hechler real

Use the Cantor pairing function

    pair(u,v)=(u+v)(u+v+1)/2+v.

It is injective and at least v. Define in W[a]

    K_(-1)=0,    K_n=pair(K_(n-1),a(n)),
    e(n,k)=2^(n+k+1)+n,
    X_a={e(n,K_n):n<omega}.                             (4)

The map e is an injection. Given a value y in its range, let t be the
integer with 2^t<=y<2^(t+1). Then

    n=y-2^t,    k=t-n-1.

For values constructed in (4), t=n+k+1 and n<2^t, so this inversion is
valid. Moreover, for n>=m,

    e(n,k) mod 2^m = n mod 2^m.                         (5)

The singleton slalom T_n={K_n} satisfies K_n>=a(n), so Lemma 2 applies.
Let k_j be the successive X_a-visit positions of d, and put

    y(j)=d(k_j),
    c_l(j)=the l-th binary digit of y(j),   l,j<omega.  (6)

There are infinitely many visits. Since d eventually exceeds every
constant, each fixed member of X_a occurs only finitely often. Thus
the row indices decoded from the y(j) are unbounded.

Knowing n and K_n recovers a restricted to n+1: invert the pairing
recursively n+1 times. Consequently the whole integer trace y recovers
a. Conversely y is definable from a and d. The entire matrix (c_l(j))
recovers y by

    y(j)=sum_(l<omega) 2^l c_l(j),

where each column has only finitely many nonzero terms. Therefore

    W[d,(c_l:l<omega)]=W[a,d].                          (7)

This recovery is uniform on all B-generics. The first Hechler filter
is determined by a, and the full terminal filter by a and d. Hence
the corresponding complete Boolean generation in Section 4 is exact.

## 4. Every finite group is a good mixed Cohen factor

Set F_0=A and, for m>=1, put

    u_m(j)=y(j) mod 2^m,
    F_m=<A,c_0,...,c_(m-1)>_complete=<A,u_m>_complete.   (8)

For every residue r<2^m, infinitely many n>=m satisfy n=r mod 2^m.
Equation (5) gives infinitely many X_a-values labeled r, independently
of the values of a. Apply Theorem 3 with the constant alphabet 2^m and
the residue label. It follows that

* u_m is full-support Cohen over W[d];
* the m binary planes are jointly Cohen over W[d];
* under (1), F_m forces B/G_(F_m) precaliber omega_1.

The specified finite-coordinate product interpretation also shows
that F_m forces F_(m+1)/G_(F_m) is the Cohen algebra, with c_m its
full-support Cohen real. These are actual successive factors, with
the indicated embeddings. They are not just abstractly isomorphic
forcing notions.

Equation (7) gives

    <union_(m<omega) F_m>_complete in B = B.             (9)

All the finite readers can be preserved simultaneously in comparisons:
their deciding antichains and certificates form one countable package.
The diagonal readers of the next section can be included in that
package as well. This does not assert that the full matrix is Cohen.

## 5. A good diagonal reader outside every finite factor

Define one binary reader

    r(j)=c_j(j).                                       (10)

At its j-th visit, label an X_a-value by its j-th binary digit. That
label has both fibers infinite: choose arbitrarily large n>=j+1
having the desired j-th bit, then use (5) with m=j+1. Theorem 3 proves
that r is full-support Cohen over W[d] and that its mixed quotient
has precaliber omega_1 under (1).

There is a stronger statement. Fix m>=1 and use the position-dependent
reader whose j-th label is

    y(j) mod 2^m,                              if j<m,
    (y(j) mod 2^m, the j-th digit of y(j)),     if j>=m. (11)

Every fiber is infinite. For j>=m, any prescribed low m bits and j-th
bit are consistent. Infinitely many n>=j+1 have those bits; equation
(5) makes the corresponding X_a-values witnesses. For j<m the earlier
residue argument applies.

Theorem 3 says that (u_m,r restricted to [m,infinity)) is jointly
full-support Cohen over W[d]. The omitted first m bits of r are
already determined by u_m. Thus the tail of r is Cohen over
W[d,u_m], and

    <A,r> is contained in none of the F_m.              (12)

This noncontainment holds on every positive F_m-cone, since a Cohen
tail is new there. Under (1), the exact larger mixed factor

    H_m=<F_m,r>_complete

also has a precaliber omega_1 quotient in B, by applying Theorem 3
directly to (11). This is a positive example escaping finite capture,
not a counterexample to Knaster.

## 6. An explicit maximal antichain lost at the limit

Give U=union_m F_m^+ its inherited forcing order. Each F_m^+ is regular
in U: any condition of U lies in some later F_l, where every maximal
antichain of F_m is still maximal. However, U is not regular in B.

For each k>=2 define the Boolean element

    b_k=||c_k(0)=1|| meet
        meet_(2<=i<k) ||c_i(0)=0||.                    (13)

It belongs to F_(k+1) and is positive, by finite full support. The b_k
are pairwise disjoint. They are a maximal antichain in U. Indeed,
given q in F_m^+, choose l>=max(m,2). Mutual genericity of the finite
planes makes

    q meet ||c_l(0)=1||

positive in F_(l+1). Below this element, decide the first coordinate
bits from 2 through l. The least index k with bit one gives a positive
extension below b_k. Thus some b_k is compatible with q.

Their join in B is instead

    join_(k>=2) b_k = ||y(0)>=4||.                     (14)

This is not the unit. Take a first-stage stem a(0)=0 and a terminal
stem d(0)=2, with zero bounds. Then K_0=pair(0,0)=0 and e(0,K_0)=2.
The terminal real visits X_a at its first position, so this positive
B-condition forces y(0)=2. It is incompatible with every b_k.

The full matrix is not Cohen even over W. It lies in the old meager set

    union_N intersection_(l>=N) {z:z_l(0)=0}            (15)

of 2^(omega times omega). Each closed set in this union is nowhere
dense. Every integer y(0) has only finitely many binary digits, which
proves membership in (15). This does not contradict joint genericity
of any finite number of planes.

## 7. Consequence for the repair strategy

The existing [countable-limit obstruction](asymmetric_homogeneity_obstruction.md),
Section 5, already showed that increasing Cohen domains can have a
nonregular union. Its SHA-256 is
`06444950B6F1CC5456D20E384FBF39E77F1AA940BBCA083A652C4E2A07DE6B48`.
The additional point here is that the phenomenon occurs for explicit
full-support mixed readers in the prepared two-Hechler algebra, with
all their finite exact quotients already good. Every successive step
really adds a fresh Cohen plane, and (13) is an explicit lost maximal
antichain. The diagonal reader also gives a good single factor outside
all the finite ones.

Thus a proof that all finite reader combinations are good, even with
complete generation of B, would not supply the arbitrary-factor
theorem by taking their direct union. It must control the completed
factor and the actual maximal antichains there. Nothing above produces
a bad mixed Cohen quotient. A direct arbitrary-factor argument or a
representation theorem remains necessary, as does the global repair.

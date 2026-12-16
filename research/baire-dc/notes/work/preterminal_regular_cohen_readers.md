# Preterminal regular Cohen readers

2 November 2026. New author derivation. No independent review or formal
verification. This extends the controlled class of relative Cohen
endpoints; it does not establish a representation theorem for all of them.

The homeomorphism in
[Preterminal homeomorphisms of fresh-branch endpoints](preterminal_homeomorphisms_of_fresh_endpoints.md)
can be replaced by any preterminal Cohen name which Cohen forcing
forces to be a Cohen real. A countable collection of finite certificates
allows the branching evaluation to preserve this property.

## 1. A countable certificate for a regular Cohen reader

Write C=2^{<omega}, with longer strings stronger. A reader consists
of input-open sets U_t subset C, one for each output string t in C.
Membership sigma in U_t means that input sigma guarantees output t.
Require the following conditions.

1. U_empty=C, each U_t is closed under strengthening, and U_u subset
   U_t whenever u extends t.
2. If t and u are incompatible output strings, every member of U_t
   is incompatible with every member of U_u.
3. For every n, the union of U_t over t in 2^n is dense in C.
4. For every input string sigma, there is an output string t_sigma
   such that, for every u extending t_sigma, some input sigma'
   extending sigma belongs to U_u.

Add explicit witnesses to conditions 3 and 4. For condition 3, give,
for each sigma and n, an extending input string and an output string
of length n with the required membership. For condition 4, give
t_sigma and the extending input witness for each eligible u.

The sets U_t and all these witnesses are countably coded. Each
requirement on a fixed tuple of indices is a finite test on that
code. Prefix and incompatibility tests involve finite strings, and
membership in U_t is one bit of the code. Witness indices may depend
on other code entries, but an individual test still reads only
finitely many entries.

Conditions 1--3 assign a unique binary output eta_U(z) to every Cohen
input z over a model containing the code. The output is read by the
unique length-n string t for which some prefix of z belongs to U_t.
Condition 4 makes this output Cohen over the same model: for any
dense open output set D and any input sigma, choose u in D extending
t_sigma and then the certified input extension in U_u.

Conversely, let eta be any C-name which C forces to be a Cohen real
over the ground model. Set

    U_t={sigma: sigma forces t initial in eta}.

Conditions 1--3 hold. The name defines a complete map from the output
Cohen algebra into the input Cohen algebra on its regular-open
support. The upper projection of any nonzero input sigma to this
output factor is positive. Choose an output cylinder t_sigma below
that projection and inside the support. Every extending output
cylinder u is then compatible with sigma, so some input extension
sigma' forces u initial in eta. This proves condition 4. Countability
of C permits choosing all the witnesses as one real code.

Thus these certificates include arbitrary regular Cohen readers,
including proper Cohen subfactors and readers which are not continuous
on all of Cantor space. A representative reader is needed only on
Cohen inputs.

## 2. The relative genericity lemma

**Lemma 1.** Let M subset N be transitive ZFC models, x in N be a
binary real new over M, and U in N be a certified reader as above.
For d full Hechler generic over N, put

    z=tau_x(d),    c=eta_U(z),

using the binary fresh-branch output of the preceding note. Then
c is Cohen over M[d], on every full Hechler cone of N.

First, z is Cohen over N. Given a finite current visit word and a
dense open input set in N, append visits with any desired extending
word, above the finitely many Hechler bounds. Thus eta_U(z) is defined.

For the stronger conclusion over M[d], fix an old-Hechler name D
in M for a dense open set of output strings. Start with a full
N-condition whose current visit word is sigma. Use the reader's
certificate t_sigma. This is a finite string, so it belongs to M.
Apply the old rank descent and fresh-branch avoidance lemma to

    E_(t_sigma)={p: p forces some u extending t_sigma into D}.

As in Lemma 1 of the preceding note, extend to an old stem in this
set without adding visits, and merge its old bound with the full
bound. The visit word is still sigma. Let u be the resulting output
word forced into D. Condition 4 supplies sigma' extending sigma with
sigma' in U_u. Append visits spelling its remaining bits. The result
forces both u initial in c and u in D. This proves the lemma.

This argument uses a finite input extension supplied by the certificate.
It does not require a continuous inverse, a total continuous reader,
or a reader code in M.

## 3. The full quotient conclusion

Work in W. Let R have ccc finite powers and suppose

    coneFA_omega1(Split(R)).                              (1)

Let dot x be forced new over W, and let dot U be any R-name for a
certified regular Cohen reader. Define

    B=RO(R*H_d^full),    A=RO(H^W),
    c=eta_(dot U)(tau_(dot x)(d)),
    F=<A,c>_B.

**Theorem 2.** F forces B/G_F to have precaliber omega_1.

Here are the additional checks needed to use the full branching proof.

**Reader validity.** Include the countably many coordinate-deciding
antichains for the full reader code and its certificates among the
dense requirements in Split(R). Every evaluation filter H_z gives
a valid code U_z. A failed test would be witnessed by finitely many
decided code entries. Directedness would give one original R-condition
deciding all those values, contrary to the forced validity of the
reader. This also verifies the codes on new auxiliary branches.

**Normalization.** If a B-condition forces an output prefix t, refine
it so that a finite input prefix sigma belongs to U_t and is already
spelled by the terminal stem's visits. Decide the membership certificate
and the necessary x-bits in its R-component. Such refinements are
dense because tau_x(d) is Cohen in the preterminal model, and the
reader describes its actual output. These are finite assertions.

**Auxiliary genericity.** The branching selection produces a ground
continuous injection X on Cantor space, the evaluated reader U_z,
and continuous bound evaluations, as in the previous full proof.
For an auxiliary Cohen branch z over W, X(z) is new over W and
U_z belongs to W[z]. Choose d full Hechler over W[z]. Lemma 1 now
gives the required Cohen output over W[d]. The normalized finite
output prefix puts it inside the original raw Cohen support.

**Finite compatibility.** For a rectangle with output prefix u in
this induced generic filter, some finite input sigma, already a
prefix of tau_(X(z))(d), belongs to (U_z)_u. This membership is a
single finite-code assertion. Along with the finitely many required
bound values and x-bits, one original R-condition in H_z realizes
it. Extending the finite stem of d through sigma and taking the
maximum of the finitely many bounds gives the original-ground
B-condition which contradicts a disjoint rectangle. This is exactly
the finite-witness step of the preceding proof with a membership
certificate replacing its homeomorphism table.

The remaining steps are unchanged: select an uncountable J in W,
bound each continuous family of terminal bounds uniformly by an old
function, and use old Hechler ccc to select an uncountable I in W[d].
All finite subsets indexed by I survive the endpoint quotient.
Because I is already in W[d], no uncountable set from the auxiliary
branch extension is reflected back. This proves the theorem.

The detailed two selection steps and the original finite-witness
argument are in
[Branching evaluations for full fresh-branch endpoint quotients](branching_forcing_criterion_for_fresh_endpoints.md).

## 4. Subfactors and the remaining representation problem

**Corollary 3.** Let c be as in Theorem 2. If E is a complete algebra
with

    A subset E subset <A,c>

and E/A is a single-Cohen factor, then E forces B/E to have
precaliber omega_1.

In the A-extension, <A,c>/A has a countable dense presentation.
Its quotient by E/A still has a countable dense presentation, using
the surviving members of that presentation. Factor B/E through
<A,c>/E and then B/<A,c>. A countable first forcing followed by a
forced precaliber-omega_1 forcing has precaliber omega_1, proving
the corollary. This allows further terminal-base-coded Cohen
subfactors of a controlled endpoint.

Theorem 2 supplies finite certificates for all preterminal regular
Cohen transformations of a fresh-branch output. What remains unproved
is that an arbitrary relative Cohen endpoint in R*H_full belongs to
one of these controlled factors. The fact that every terminal name
has a countable code does not prove such membership or provide these
input-output certificates.

The [correlated-pair example](correlated_good_endpoints_generate_mixed_algebra.md)
also prevents replacing that missing representation theorem by a
common Cohen upper factor for all controlled endpoints. Two of them
already generate a mixed quotient which is nowhere sigma-centered.

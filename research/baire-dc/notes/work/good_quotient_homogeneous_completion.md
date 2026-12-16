# Homogeneous completion for small subalgebras with good quotients

18 October 2026. Author-complete; submitted for independent review.

The closure theorem below preserves existing automorphisms and extends
all isomorphisms in a specified, dynamically tested class. Its new
conclusions are a Knaster quotient over the original algebra, a
sigma-centered variant, simultaneous closure through a regular-length
schedule, and capture of all small good endpoints in the final algebra.
The underlying coset-tree
extension is retained machinery, not a new construction here.

The theorem does not establish goodness of arbitrary relative Cohen
endpoints. That distinction remains essential to the repair problem.

## Definitions and main theorem

All constructions, cardinalities, complete algebras, and maps in the
theorem are in one ground model V of ZFC. Write c=(2^omega)^V.
Fix one of two properties Q: Knaster, or sigma-centered. A complete
subalgebra E of a complete Boolean algebra B is **Q-good in B** if

    E forces B/G_E has property Q.

Knaster means that every uncountable family of positive conditions
contains an uncountable pairwise compatible subfamily. In the proof,
"good" always refers to the one fixed choice of Q; the two choices
produce separate constructions. Scheduling all Knaster-good maps does
not assert a sigma-centered tail.

The quotient is the specified complete quotient, with its usual dense
forcing presentation. A complete algebra or quotient is called
sigma-centered when its positive forcing has a countable centered
dense cover; this is equivalent to a countable centered cover of all
its positive elements.

A complete subalgebra E is **less than lambda generated** if there is
a set X of cardinality less than lambda such that E is the smallest
complete subalgebra of its ambient algebra containing X. Generation
here permits arbitrary joins and meets, not just finite Boolean
operations. Complete generation in a complete intermediate subalgebra
agrees with complete generation in the final ambient algebra.

**Theorem.** Suppose lambda is regular and uncountable,

    lambda <= c, and c^{<lambda}=c.                     (1)

Let B be a complete ccc algebra with |B|<=c, and let Gamma be a subgroup
of Aut(B) with |Gamma|<=c. There exist a complete ccc algebra D containing
the specified B completely and a subgroup Gamma* of Aut(D) extending
the given action, such that:

1. |D|<=c and |Gamma*|<=c.
2. B forces D/G_B has property Q. If B has property Q, so does D.
3. Whenever E_0,E_1 are less than lambda generated complete subalgebras
   of D, both good in D, every complete isomorphism f:E_0->E_1 is the
   restriction of an automorphism in Gamma*.

In particular, if such an f fixes a complete parameter algebra A
pointwise, its extending automorphism fixes A pointwise. The other
automorphisms already in Gamma* need not fix that A. No single base is
required to be fixed globally by the acting group.

The Knaster choice is the main version. The sigma-centered choice is
a stronger tail conclusion for the more restricted class of tasks.

One may additionally interleave a full ordinary Hechler step after
every round. The three conclusions still hold. With these steps, D
forces

    b >= lambda, cov(M) >= lambda, add(M) >= lambda.    (2)

It also supplies, for every earlier round, a later meager Borel code
covering the full final interpretations of all meager Borel codes in
that round's extension. This uses two later full Hechler steps and the
separate Cohen-then-domination lemma pinned below.

It forces the continuum to equal the ground cardinal c. Thus when
lambda=c, all three invariants in (2), and d, equal c. The assertion
about add(M) uses the standard identity stated below as a separate
literature input. The full-prefix cover follows from the separate
two-step argument, not merely from these cardinal-invariant bounds.

## Iteration and endpoint lemmas

**Lemma 1.** A finite-support iteration of forced sigma-centered
forcings with at most c many coordinates is sigma-centered.

Fix names for countable centered covers at the coordinates. Densely,
each supported iterand condition has a cover index decided by its
preceding condition. This follows by induction on the iteration length:
at a successor first decide an index for the last component, then
normalize its prefix; at a limit a condition has bounded finite
support. Strengthening the prefix preserves decisions at higher
coordinates. This also accounts for new lower coordinates introduced
while deciding indices.

Choose a countable family of total assignments from the coordinate set
to omega realizing every finite assignment. To construct it, inject
the coordinate set into 2^omega. For each finite binary prefix length
and each map from the finitely many prefixes to omega, use that map
on the coordinate codes. A sufficiently long prefix separates any
given finite set, so this countable family has the required property.

Color a normalized condition by an assignment agreeing with its
finitely many decided cover indices. For finitely many conditions
with the same color, process the union of their supports increasingly.
At a coordinate, the common preceding condition forces all relevant
components into the same centered class. It therefore forces a common
extension; choose a name for one, with an arbitrary default away from
that preceding condition. No additional support is needed to make
this choice. The resulting finite condition extends the whole family.
Thus each color is centered. This proves the lemma. The same proof
works in an extension in which the coordinate set has size at most
that model's continuum.

For the Knaster version we use the standard finite-support iteration
theorem for forced Knaster posets, at arbitrary ordinal length, already
retained in `equivariant_repair.md`. We also record the fixed-poset
preservation needed for its attachment application. A ground Knaster
poset remains Knaster after ccc forcing. Given a name for an uncountable
family, choose distinct old poset elements p_xi and ccc conditions
a_xi forcing their membership. Thin the p_xi to an old uncountable
linked family. Some ccc condition forces uncountably many of the
corresponding a_xi into the generic filter: otherwise that index set
would be forced countable, hence bounded by one ground countable
ordinal using ccc, contradicting the positive a_xi at larger indices.
This supplies a forced uncountable linked subfamily. Applying the
argument below any proposed counterexample condition proves the claim.

**Lemma 2 (composition and descent).** If E lessdot B lessdot D,
E forces B/E has Q, and B forces D/B has Q, then E forces D/E has Q.
Conversely, if E forces D/E has Q, then E forces B/E has Q.

For composition use the exact quotient factorization

    D/E = (B/E) * (D/B)

up to the specified forcing equivalence, and the respective two-step
iteration theorem. For descent, in the E-extension the smaller quotient embeds
completely into the larger. A complete subalgebra of a sigma-centered
complete algebra is sigma-centered: intersect a centered cover with
its positive elements. A finite such family has nonzero meet in the
larger algebra and the same nonzero meet in the subalgebra. If the
cover was initially only dense, first extend it to a cover by assigning
each positive Boolean element a dense condition below it. This proves
descent for sigma-centeredness, including its forcing formulation.
For Knaster, an uncountable family in the smaller complete algebra
has an uncountable linked subfamily in the larger one, and the
nonzero pairwise meets are the same in the smaller algebra.

Thus old Q-good endpoints remain good through any Q tail.
Their automorphic images are good as well, by transporting the quotient
and its cover. No corresponding assertion about a newly created
endpoint follows merely from total sigma-centeredness.

For arbitrary-length finite-support iterations the general retained
conclusion is Knaster, not sigma-centered. The continuum bound in
Lemma 1 matters: the finite-function Cohen forcing on kappa coordinates
is not sigma-centered when kappa>c. Indeed, unions of the hypothetical
countably many centered classes would be partial binary functions;
the legal conditions assigning different bits to two coordinates
would separate their countable value vectors, injecting kappa into
a set of size c. The construction below keeps the entire number of
attachments at most c, rather than applying an unbounded sigma-centered
preservation assertion.

## Simultaneous equivariant extension step

We use the quotient-controlled coset-tree theorem in
`equivariant_repair.md`, Section 2, together with the unchanged-base
amalgam factorization checked in `unary_mask_relative_homogeneity_step.md`.
Only its following extension to a set of labels is needed.

Let C be complete ccc, |C|<=c, let Gamma_C<=Aut(C) have size at most c,
and let T be at most c many complete isomorphisms

    f_t:E_(t,0)->E_(t,1),

whose two endpoints are good in C. Put Lambda=Gamma_C*F(T). Use the
same coset-tree construction, now with one free generator for each
t in T: vertices are g Gamma_C, and an edge indexed by (g,t) joins
g Gamma_C to gt Gamma_C. Vertex maps obey

    j_(g gamma)(b)=j_g(gamma(b)),
    j_g(f_t(e))=j_(gt)(e),  e in E_(t,0).               (3)

This is the retained Bass-Serre tree construction with a set of loop
labels. Reduced-word normal forms give a tree and exactly the same
unchanged-base finite-subtree embeddings. Left translation preserves
(3), extends the old group action on the root C, and makes the new
generator t extend f_t. Translates of the endpoints remain good.
There are at most c vertices and edges.

Attach vertices in a parent-before-child well-order. Each attachment
has, over the algebra already constructed, the fixed quotient of its
new vertex by its incident endpoint. That endpoint forces this quotient
to have Q. In the sigma-centered case its old centered cover remains
a centered cover in the larger old-side extension, since its finite
common-extension witnesses remain available. In the Knaster case the
fixed-poset preservation argument above applies: the old-side quotient
over the endpoint is ccc, by the complete endpoint embedding and the
inductively maintained ccc tree construction. This is not a recomputation
of the vertex algebra or its quotient in the larger model.

The canonical finite-support tree amalgam C' consequently has a
quotient with Q over C, by the appropriate iteration theorem. Its root
and finite-subtree
embeddings are complete by the retained canonical amalgam construction.
The dense finite normal forms have cardinality at most c. Since C' is
ccc, each element of its completion is a join of a countable antichain
of those forms, so |C'|<=c^omega=c.

There is an action of Lambda on C', but it need not be faithful. For
the next round use its image Gamma_C' as a subgroup of Aut(C'). The
old Gamma_C embeds faithfully into this image because its restriction
to the root was already faithful. Identify it with that embedded
subgroup. This choice preserves every actual relation among the
automorphisms already constructed, even if some new generators happen
to act identically. It avoids discarding such relations in later
free-product constructions. The new group still has size at most c.

## Counting the tasks

If |C|<=c, there are at most c complete isomorphisms between less than
lambda generated complete subalgebras of C. To see this, choose a
generating list X=(x_xi:xi<kappa), kappa<lambda, for a domain and record
the image list Y=(f(x_xi):xi<kappa). The domain is the complete closure
of X and the range is the complete closure of Y. A complete homomorphism
is determined by its values on complete generators: the set where two
such homomorphisms agree is closed under all Boolean operations and
all joins. Thus (X,Y) determines at most one map.

By (1) the number of these pairs of lists is at most

    sum_{kappa<lambda} c^kappa = c.

Requiring both quotients to have Q merely selects a subset
of this set of tasks. No decision procedure for goodness is asserted
or needed; this is a set-theoretic existence construction in V.

This also counts all relevant base-fixing tasks without choosing bases
in advance. If A is less than lambda generated and E is countably
generated over A as a complete algebra, then E is less than lambda
generated. This includes a specified relative Cohen extension of A.
Any isomorphism of such endpoints fixing A is among the maps counted
above, provided both endpoint quotients are good.

## The schedule and its canonical limits

Construct complete ccc algebras B_alpha and groups Gamma_alpha for
alpha<=lambda, starting with B_0=B and Gamma_0=Gamma. Groups are
identified along the faithful inclusions described above, and their
actions extend coherently.

At round alpha, either let C_alpha=B_alpha, or, for the optional
Hechler version, let

    C_alpha=RO(B_alpha*H_full).

In the latter case extend each old automorphism by transporting all
bound names and retaining finite terminal stems. These extensions fix
the new canonical Hechler real, respect group multiplication, and
restrict to the given old automorphisms. This is the functorial lift
already recorded in `weaker_repair_invariant.md`.

Use the simultaneous step to extend every good-endpoint isomorphism
between less than lambda generated complete subalgebras of C_alpha.
Call the resulting algebra B_(alpha+1), and take the image group as
Gamma_(alpha+1). Every previously good endpoint remains good by
Lemma 2, including across the optional Hechler step.

At a limit beta, use the completion of the canonical finite-support
direct-limit forcing. More explicitly, expand every coset-tree step
into its parent-before-child attachments, include each optional full
Hechler step, and use their finite-support iteration presentation over
B. The limit is its regular-open completion. Each earlier algebra
embeds completely as the corresponding initial iteration segment.
Finite normal forms from the earlier rounds form a dense subset.
No completeness claim is inferred from an arbitrary increasing union
inside a separately specified ambient algebra.

Every earlier group element preserves each later stage on which it has
already been defined, and these actions agree on overlaps. At a limit
it therefore gives an order and incompatibility automorphism of the
dense union, with its coherent inverse. Extend it uniquely to the
Boolean completion. Multiplication is preserved on the dense union
and hence on the completion. The union group is faithful because any
nonidentity old element already acts nontrivially at an earlier stage.

Each round has at most c attachments. There are lambda<=c rounds, so
the total number of iteration coordinates is at most c. Over a
B-generic extension, every displayed coordinate is still forced to
have Q. For the sigma-centered choice, its indexing set has size at
most that model's continuum. The appropriate iteration theorem proves

    B forces B_lambda/B has Q.                         (4)

This proves ccc of the full construction without circular use of the
capture argument below. The dense presentations and the acting groups
have cardinality at most c throughout. The optional full Hechler steps
also have dense presentations of size at most c: a ccc forcing of size
at most c has at most c^omega=c nice names for reals. At all completions,
ccc bounds the number of elements by c^omega=c. Put D=B_lambda and
Gamma*=union_{alpha<lambda} Gamma_alpha, with the limit actions.

If B has Q, (4) and two-step composition make D have Q.
All the stated size and quotient assertions follow.

## Capture and final homogeneity

Every Boolean element of D is captured by one earlier B_alpha.
Choose a countable antichain of finite normal forms whose join is that
element. Each normal form belongs to some earlier round, and regular
uncountability of lambda bounds their countably many round indices.
The complete embedding of that earlier B_alpha into D preserves the
join, so the element belongs to B_alpha.

More generally, fewer than lambda many elements are jointly captured.
Each uses countably many finite forms, and regularity of lambda bounds
the union of fewer than lambda countable sets of round indices.

Now let f:E_0->E_1 be as in conclusion 3. Choose fewer than lambda
complete generators X for E_0, and consider X together with f[X].
Capture this set in one B_alpha. Since B_alpha is a complete subalgebra
of D, it contains the entire complete closures E_0 and E_1; the
closures in B_alpha and D are the same. The map f is therefore a
complete isomorphism of subalgebras of B_alpha.

Both endpoints are good already in B_alpha by the descent part of
Lemma 2, since they are good in D. They remain good in C_alpha if a
Hechler step is inserted. Hence f is one of the tasks handled in
round alpha. Its extending automorphism belongs to Gamma_(alpha+1)
and survives coherently to Gamma*. This proves conclusion 3.

If f fixes a parameter base A, that particular automorphism fixes A
because it agrees with f there. Earlier group elements may move A.
The coset-tree construction uses their translated edges and imposes
no incompatible requirement that all these moved bases be identified
pointwise with one globally fixed A.

## Additional homogeneity over designated prefixes

The same construction can additionally arrange the following property
for every designated previous-round algebra B_beta: every complete
isomorphism fixing B_beta between two complete subalgebras of D that
are countably generated over B_beta and good in D extends to Gamma*.

At round alpha schedule these tasks for every beta<=alpha, as well as
the small-endpoint tasks above. A map fixing B_beta is determined by
a countable list of extra domain generators and their images. There
are at most c such pairs of lists, even if |B_beta|=c. There are at
most c designated prefixes, so the added task set still has size c.
The simultaneous equivariant step applies even when earlier group
elements move B_beta: the new extending automorphism fixes B_beta
because the requested map does, while translated edges use its images.

For a final map of this kind, capture the extra generators and their
images in a common round alpha above beta. The complete closures over
the already contained B_beta then lie in B_alpha. Final goodness
descends to that stage, so the map is scheduled and its extension
persists. All size, quotient, and optional Hechler conclusions remain
unchanged.

These designated bases may have size c and need not be less than
lambda generated. This variant is therefore not itself the historical
small-parameter-base requirement. The main theorem handles genuinely
small generated endpoints separately.

If lambda>omega1, every name for a sequence of ordinals of length
omega1 is captured by a bounded round. For each entry use a countable
deciding antichain; all their Boolean coefficients, and the countable
finite-form representations of those coefficients, use at most omega1
rounds. Their supremum is below lambda. Moreover those coefficients
generate a complete parameter algebra with at most omega1 generators.
This is a small capture algebra; it is not thereby a base for which
every relative Cohen endpoint is good.

## Optional domination and category bounds

Suppose a full Hechler step is included in every round. In a D-generic
extension, any family of fewer than lambda reals is contained in an
earlier stage extension. Indeed, take names for an enumeration of the
family, use countable deciding antichains for each real name, replace
their Boolean conditions by countable antichains of finite forms, and
apply the same regularity argument. A later full Hechler real eventually
dominates every real in that earlier model. Later forcing preserves
the resulting inequalities. Therefore b>=lambda.

The parity of a full ordinary Hechler real is Cohen over its preceding
model: any finite binary extension can be achieved by choosing new
integer entries of the required parities above the finitely many
lower bounds. Thus a subsequent step also supplies a real outside
every earlier coded meager Borel set. Every family of fewer than lambda
meager Borel codes is captured in an earlier round, so it cannot cover
the final real line. Arbitrary meager sets have meager Borel supersets,
and hence cov(M)>=lambda.

The standard ZFC identity add(M)=min{b,cov(M)} now yields
add(M)>=lambda. This identity is the separate literature input here;
see Section 3 of [Jonathan Schilhan, Generalised pseudointersections](https://onlinelibrary.wiley.com/doi/full/10.1002/malq.201800084).

Since D is ccc with a dense presentation of size at most c, it has at
most c^omega=c names for reals. Old reals and their cardinality are
preserved, so the final continuum is c. When lambda=c this also gives
b=d=c and cov(M)=add(M)=c.

Those cardinal bounds concern fewer than lambda many reals or meager
codes. Full coverage of every meager Borel code over a whole prefix,
which may have c many codes, follows from a separate two-step argument.
Fix a round beta and work in M=V[G_(B_beta)]. Choose two later full
Hechler steps. The parity z of the first real is Cohen over M. The
second Hechler real d dominates every real in the full model preceding
that second step, which contains M[z], including all of M[z]'s functions
omega->omega. Intervening complete extensions do not affect this fact.

Apply the Cohen-then-domination lemma pinned below. Explicitly put

    g(0)=0,  g(n+1)=max(g(n)+1,d(g(n))),
    W={x in 2^omega: for all sufficiently large n,
                         x|[g(n),g(n+1)) != z|[g(n),g(n+1))}.

The code W is meager and covers the full interpretations of every
M-coded meager Borel subset of 2^omega. To recall the key point of
the separate proof, write such a set inside an increasing old sequence
of closed nowhere dense sets F_k. Cohen genericity supplies a function
f in M[z] such that the word z|[k,f(k)) avoids F_k after every binary
prefix of length k. Eventually d(k)>=f(k), so a point in any fixed F_K
must eventually differ from z on the displayed g-blocks. This proof
covers new points of the old Borel sets, not only the old reals.

The closed nowhere dense decomposition of W persists, and each Borel
inclusion into W persists by absoluteness of emptiness of a Borel
difference. Thus the same code works in the final D-extension and
in further forcing extensions. Regular uncountability of lambda
ensures two later Hechler steps after every beta<lambda. No assertion
that a single full Hechler step alone has this coverage property is used.

## Cardinal examples and use for the research project

The choice lambda=omega1 always satisfies (1), because c^omega=c.
It gives homogeneity for all good countably generated complete
endpoints, including endpoints countably generated over a fixed
countably generated parameter base.

For parameter bases generated by at most omega1 elements, assume

    2^omega=2^{omega1}=omega2

and take lambda=c=omega2. Then
c^{omega1}=(2^omega)^{omega1}=2^{omega1}=c, so c^{<omega2}=c.
Every such base and each of its relative Cohen extensions is less
than lambda generated. The theorem therefore handles every
base-fixing isomorphism between these endpoints for which the two
whole quotients in D have the chosen property Q. With interleaved Hechler,
the displayed b, d, cov(M), and add(M) all equal omega2.

The actual pure-Hechler algebra used in the Borel-mask theorem has
size at most c: successively use ccc nice-name counting for real
bounds, the countable initial stages, the omega1 many finite supports,
and the terminal full Hechler step. Its ccc completion still has size
at most c. Its ordinary stem presentation is sigma-centered.
The all-Borel theorem supplies good initial endpoints for every
specified old Borel mask. Thus those endpoints and their requested
maps fall within this closure theorem, and their goodness persists
through its subsequent steps.

This removes the scheduling, existing-action, and canonical-limit
obstacles for the good-endpoint class, including parameter-sized
bases under the stronger cardinal arithmetic. It does not show that
every required relative Cohen endpoint is good. In particular, adding
a full Hechler real preserves old good endpoints but does not prove
goodness of new mixed endpoints using that real. The all-Borel theorem
does not classify all such endpoints. The construction does provide
bounded parameter-name capture and persistent full-prefix category
covers. It does not prove that each parameter has a suitably small
capture base all of whose required relative Cohen endpoints are good,
nor does it complete the historical HOD/definability argument. These
remain separate obligations before a full repair can be claimed.

## Retained construction inputs

The new proofs above establish the sigma-centered bounds, task
counting, capture, and saturation. They use the canonical coset-tree
and unchanged-base amalgam constructions at the following exact pins:

* `equivariant_repair.md`, Section 2:
  `759F02275945393C0C747634F1D0000A8F7A2E613BB2D8BE5F1AEE7241BFDC43`.
* `unary_mask_relative_homogeneity_step.md`:
  `2416DA7C6CB3E792D27408113D9BA50398A9D00241750B08396E57FB8795A6F0`;
  its audit:
  `23A109F7EE1E1144CBB87DA74892DBB36E58A38F72A22018D1E6E38D8D856914`.
* `weaker_repair_invariant.md`, for the functorial full-Hechler lift:
  `A6BC9DE7C46A03E88D449855A480535BD9F0B74E79755C8A987161AB141B799C`.
* `all_borel_terminal_mask_quotient.md`, for the initial good endpoints:
  `94484BBFF51DAD1F04A51B82E8D8BDBEF1530F4112C610939241CB98859D5483`.
* `cohen_then_domination_meager_cover.md`, for persistent full-prefix
  category coverage:
  `1F3269C6945EACDC0071CE1BEC8F70DBBA2F8260A07139297E120A207E17FD54`;
  its independent audit:
  `86FAF0409474207D7C9A20D3F7C7A5451CE55FB0D723F198E6C4FFE293ECEC87`.

The theorem is conditional on those retained canonical construction
inputs. It makes no novelty claim and is not a completed consistency
proof of the original target.

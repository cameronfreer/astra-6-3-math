# Cohen reservoirs preserve an old graph cover but create a new non-BP set

18 October 2026. Author-complete; submitted for independent review.

An automorphism extending a good relative Cohen isomorphism need not
produce an independent copy of the whole source algebra. The example
below preserves a fixed pair-graph cover and extends every relative
Cohen isomorphism over its fixed base. It nevertheless has a different,
explicit non-BP set coded by one omega_1-sequence of ordinals.

## Setup and conclusions

Work in M, a model of ZFC. Let r code the open edge relations of
graphs G_z on omega_1, on a specified old clopen domain, and assume

    Cohen forces G_z has no uncountable clique on that domain. (1)

Define X_r by existence of an uncountable clique, restricted to
that domain. Let B be Knaster. Let

    A=RO(B*H_0^full*H_1^full).

Let W be the A-name for the meager F_sigma cover supplied by the
pure-Hechler burial theorem. Thus A forces X_r subset W, and the
same cover works after one further full Hechler step. For an
uncountable cardinal kappa put

    D=RO(A*Add(omega,kappa)).

Here Add(omega,kappa) consists of finite binary partial functions
on kappa times omega. Then:

1. D forces X_r subset W.
2. If E is a complete subalgebra of D generated over A by countably
   many Boolean elements, then E forces D/E forcing-equivalent to
   Add(omega,kappa).
3. Every complete isomorphism f:E_0->E_1 fixing A, between two such
   subalgebras, extends to an automorphism of D fixing A. In
   particular this applies to arbitrary relative Cohen endpoints
   E_i/A. Their quotients are Knaster.
4. D forces that the first omega_1 coordinate Cohen reals form a
   Luzin set with no Baire property. This set belongs to final
   HOD(S), where S is the class of omega_1-sequences of ordinals.

Thus the construction answers the bounded extension question
positively. It cannot serve as the final forcing for the repair.

## Countable coordinate capture and cover preservation

Both A and D are ccc. Every Boolean element of D has a countable
antichain representation by conditions (a,p), with a in A and p
an actual finite Cohen condition. Every name for a real therefore
uses only countably many Cohen coordinates, in addition to A.
The same holds simultaneously for countably many Boolean elements.
The union of those finite supports is a countable set S in M.

Write

    D_S=RO(A*Add(omega,S)).

This is a complete subalgebra of D. If S is countable and nonempty,
its Cohen part is the countable Cohen forcing. It embeds completely
over A into a further full Hechler step by reading that step's
parity Cohen real and splitting its bits among S. If S is empty,
use the inclusion of A itself. Thus D_S is a complete intermediate
algebra of a forcing equivalent over A to A*H^full.

The burial theorem applied to the three full Hechler steps after B
says that this larger forcing has X_r subset W. It follows that
D_S forces the same inclusion. Indeed an uncountable clique already
in a D_S-extension remains one in the further ccc extension, and
membership in the Borel set W is absolute. A D_S-counterexample to
the cover would therefore remain a counterexample in the larger
extension.

Now let x be any D-name for a real, captured in D_S. If x lies
outside W in that intermediate model, its fixed graph G_x has no
uncountable clique there. The remaining forcing is the Cohen product
on kappa minus S, which is Knaster. It cannot add an uncountable
clique to that fixed graph. Therefore x remains outside X_r in the
full D-extension. This proves conclusion 1.

The last step is essential: capturing x alone does not capture a
possible later clique. The argument uses Knaster preservation of
the absence of such a clique, as proved in the coded graph source.

## Absorbing the small quotient

Let E be generated over A by countably many Boolean elements.
The capture argument gives a countable S in M with

    A <= E <= D_S <= D

as complete subalgebras. In an A-extension the algebra D_S/A has
a countable dense set. Its quotient by E/A consequently has a
countable dense set as well: the surviving members of the original
countable dense presentation are dense in the quotient. Denote
that quotient forcing by R_S.

Factoring over E gives

    D/E equivalent to R_S times Add(omega,kappa minus S).      (2)

The second factor is fixed Cohen forcing. This factorization follows
from the product decomposition of the Cohen coordinates before
factoring D_S over E; it does not reorder an arbitrary full Hechler
iteration.

Choose one coordinate j outside S. In the E-extension the product
R_S times the Cohen forcing at j has a countable dense set and is
atomless. Atomlessness follows by splitting a fresh Cohen bit below
any condition. The completion of any such forcing is the Cohen
algebra. This argument also handles an atomic or mixed R_S.

Absorb R_S together with coordinate j into one Cohen factor. The
remaining coordinates, plus that one replacement factor, still
have cardinality kappa. Formula (2) is therefore forcing-equivalent
to Add(omega,kappa). This proves conclusion 2. In particular the
quotient is Knaster, by the usual finite-support Delta-system
argument for Cohen forcing.

For a relative Cohen endpoint E/A, the hypotheses hold because
the countably many digit values of its specified relative Cohen
real generate E over A. Conclusion 2 does not require E/A itself
to be atomless or Cohen.

## Extending the endpoint isomorphism

Let f:E_0->E_1 be as in conclusion 3. By conclusion 2 and the
forcing maximum principle, choose complete factorization
isomorphisms

    Phi_i:D -> RO(E_i*Add(omega,kappa))

which fix E_i, for i=0,1. The quotient isomorphisms used here are
E_i-names; no common evaluation of two different generic filters
is presumed.

Since the final Cohen forcing is fixed, f induces a complete
isomorphism between the two displayed iterations: apply f to the
E_0-coefficients and keep each finite Cohen condition unchanged.
Call it f_star. Then

    sigma=Phi_1^(-1) composed with f_star composed with Phi_0

is an automorphism of D extending f. It fixes A pointwise.
Consequently it fixes the A-name for W and the graph code r.
Conclusion 1 remains true in D, including at images of all names
under sigma. This proves conclusion 3.

This is an existence result for each specified isomorphism. It
does not prescribe extensions satisfying additional group relations
between a previously selected family of automorphisms.

## Why fixing the cover prevents the independent-copy inference

More generally, suppose an automorphism sigma of a complete forcing
fixes the names r and W. If v forces c in X_r intersect W, then

    sigma(v) forces sigma(c) in X_r intersect W.               (3)

This is invariance of the forcing relation under automorphisms.
If an old stage contains W, the value sigma(c) therefore cannot,
on the positive sigma(v)-cone, be Cohen over that whole stage.
A Cohen real over a model avoids every meager Borel set coded there.

Thus endpoint extension while fixing r and W does not by itself
imply the fresh-value property used in the replication obstruction.
That property is an additional independence assertion. The present
construction supplies explicit extensions with the cover fixed.
It does not prove preservation of the cover by canonical independent
whole-stage copies over a smaller base.

## The reservoir's own Luzin obstruction

In a D-extension enumerate the first omega_1 coordinate Cohen
reals as (x_alpha:alpha<omega_1), and put

    L={x_alpha:alpha<omega_1}.

The coordinate reals are pairwise distinct, so L has cardinality
omega_1. Let Z be any meager set in the final model. Choose a
meager Borel cover of Z and a code for that cover. In the
A-extension this real code uses only countably many Cohen
coordinates, say S. If alpha is outside S, x_alpha is Cohen
over the model containing A and all coordinates in S. It avoids
the coded meager set. Borel membership remains unchanged when
the remaining coordinates are added. Hence

    L intersects every final meager set in a countable set.   (4)

In particular L is not meager. If L had the Baire property,
there would be a nonempty open U and a meager Borel set Z with
U minus Z contained in L. A comeager subset of a nonempty open
subset of Cantor space contains a nowhere-dense perfect set P.
For instance, the usual binary fusion construction chooses
nested cylinders avoiding the successive closed nowhere-dense
pieces of a meager F_sigma cover, while leaving gaps to keep
the resulting perfect set nowhere dense. Apply this inside
U minus Z. Then P is an uncountable meager subset of L,
contrary to (4). Thus L has no Baire property.

The entire array of digits of (x_alpha:alpha<omega_1) can be
coded by one omega_1-sequence of ordinals, using a fixed bijection
between omega_1 times omega and omega_1. The set L is definable
from that code. Every real belongs to HOD(S), since its digits
can also be coded by an element of S. Therefore L belongs to
HOD(S). That inner model has the same reals and Borel codes as
the final universe. A BP witness for L there would be a BP
witness outside, so universal BP fails in HOD(S) as well.

This proves conclusion 4. Preserving the particular old cover
X_r subset W and extending all relative Cohen endpoints over
the fixed base A leave this new parameter-coded obstruction.

## Exact retained inputs and limits

* `coded_pair_graph_bp_obstruction.md`, the graph convention and
  Knaster preservation of the absence of an uncountable clique:
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`.
* `pure_hechler_tail_buries_pair_graph_obstruction.md`, the fixed
  cover after two full Hechler steps and its preservation through
  a third such step:
  `E6FD75B302E239EE0B245BED30F183C1DBE373B35A8CCAEF35769F883D5C2D71`.

The quotient absorption, endpoint extension, and Luzin-set argument
are proved above. The result does not extend arbitrary isomorphisms
of endpoints in an arbitrary old algebra, does not provide the
larger parameter-base homogeneity needed by the full repair, and
does not settle the actual mixed Hechler quotient problem.

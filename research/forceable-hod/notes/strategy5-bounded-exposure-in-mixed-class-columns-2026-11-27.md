# Bounded exposure in mixed finite and self-encoding class columns

Date: 27 November 2026. Strategy 5. A concrete obstruction test for the proposed class construction. This is a theorem about the explicit independent-column architecture below, not about arbitrary class forcing.

## 1. Intended repair and test architecture

The aim is to retain V=HOD(p) for a SET parameter p while a non-OD defect moves to higher ranks in deeper grounds. A natural modification of the diagonal finite-column prototype is to make almost all columns self-encoding, so only a bounded amount of generic data remains exposed at each stage.

Test this with a progressively closed class product over L, on an ordinal-indexed separated class of set-sized intervals. Each column is an OLD set forcing, with all its name dependencies internal to that column. There are two allowed types.

* A finite column is a nonempty finite coding tower. Its final step has the form Add(lambda,1) times a high homogeneous code for the preceding column generic. The final dummy Cohen subset is not coded by any later stage of that column.
* A self-encoding column has length omega. Each stage generic is coded by the next stage at a higher interval, with the whole column bounded by a specified set-sized interval. Its entire generic filter is uniformly recoverable from the final local GCH pattern. The relevant coding positions and recovery convention are ordinal-definable from the column index.

Use sufficient separation and support rules so that the product and its tails satisfy ZFC, every set has a name with bounded column support, and local coding patterns are preserved by all other columns. Also require the standard product factorization: omitting a bounded initial family is set forcing over the remaining tail. These are explicit hypotheses, not consequences of calling an arbitrary class iteration progressively closed.

They hold for the usual separated independent products of these columns, with the ordinary small-head/closed-tail preservation argument. The positive coding input is the omega self-encoding construction. Reitz--Williams, Definition 21 and Theorem 24, give that construction and its local decoding mechanism in their more general class iteration.

## 2. Dichotomy

In this test architecture, exactly the following alternatives are relevant.

If finite columns occur unboundedly, then V is not HOD(p) for ANY set p.

If finite columns are bounded, then V has a self-HOD set-forcing ground.

Thus this particular way of limiting exposure cannot yield the requested negative example.

## 3. Unbounded finite columns defeat every set parameter

Fix a set p in the final extension. Its name has bounded column support. Choose a finite column above that bound, and let h be its final dummy Cohen generic. Because other columns are independent and that final dummy is independent of the final code of the preceding generic, the whole extension factors as W[h], where W contains p and all the other generic data, including the final coding factor of this column.

The old Add(lambda,1) order remains homogeneous in W, and h is new over W. Homogeneity implies that no new subset of ordinals is ordinal-definable from parameters in W. In particular h is not OD(p) in W[h]. Hence V is not HOD(p).

Equivalently, one can apply a bit flip beyond a deciding condition's bounded Cohen stem, fixing the name for p and all ordinal parameters. Internal names can be strengthened first to decide that stem bound. This gives the same contradiction to a purported unique definition.

Since p was arbitrary, the global-set-parameter requirement fails. The point is not merely that many generics are non-OD; each proposed set parameter misses an independently movable high final dummy.

## 4. Bounded finite columns give a self-HOD tail ground

Choose a cut beta beyond every finite column and let E be the extension of L by the tail columns. Every remaining column is self-encoding. Its generic filter is uniformly decoded in E from that column's local GCH pattern, whose preservation was stipulated in Section 1.

Every set of E is obtained from a bounded family of those generic filters and an old L-name. The ENTIRE indexed family needed by any such bounded name is OD in E, using the uniform column decoder and an ordinal bound. The product generic on that bounded set is recovered from the coordinate filters by the usual old-condition membership test. Consequently every set of E is OD, and E is self-HOD.

The omitted head has set many set-sized columns. Independence and the stated factorization give V=E[G_head] by set forcing. Therefore E is a self-HOD set ground of V.

This conclusion does not rely on E being externally recognizable as HOD(V). It is an intrinsic computation inside the tail E.

## 5. Why ordinary forward coding does not move the defect upward

In a self-encoding column, the decoder of a generic at one height is stored at a HIGHER height. Removing a bounded lower prefix does not remove the decoder of any retained later stage. Thus a tail of a completed self-encoding column continues to decode all its retained stage generics.

The desired mechanism would have to do something different: an object which is OD in the current universe must become non-OD in a deeper tail because that tail loses a decoder. To cause this for retained high objects by deleting only a bounded lower part requires a dependency not supplied by ordinary forward-in-height GCH coding. Merely making the surviving high generics individually OD in the outer model does not establish their intrinsic OD status in the deeper ground, and the construction must control this difference explicitly.

The finite-column diagonal construction removes one top layer from each column. With only set many columns, this is set forcing and gives the checked HOD descent. With proper class many independent finite columns, the same removal is an unbounded class of uncoded dummy factors, and Section 3 applies.

## 6. What the sources supply and what remains absent

Reitz--Williams' M(eta) has the required row interaction for iterated HOD, but its successor-row quotient is a proper class of homogeneous factors. It therefore falls on the unbounded-exposure side for the set-parameter test. Their N(eta) replaces those factors by self-encoding columns and makes the final model self-HOD; this is the other side of the test. The relevant statements are Definition 21, Definitions 22 and Theorem 24, and the earlier Theorem 16/Claim 17.

Primary source, reread for this test: https://juliakw.net/research/pubs/inner-mantles/inner-mantles.pdf . The present argument uses the concrete local coding and product properties stated above; it does not rely on the separate lottery-factorization passage.

The full Jensen/Zadrozny constructions have not been rederived here. No claim that they satisfy this independent-column architecture is made.

The missing ingredient is now precise. One needs genuinely interdependent higher data for which a SET of currently exposed information defines the whole universe, yet deleting a set-sized ground quotient destroys the next decoder without leaving an intrinsically self-encoding tail. Repeating a fixed key in every tail is also insufficient: the earlier mantle/HOD obstruction applies when a fixed non-OD core is captured by all grounds. The present test neither supplies such interdependence nor proves it impossible in general.

# Independent audit: all mixed single-Cohen quotients

18 October 2026. Internal mathematical review.

**Approved without correction.** This audit pins
`sweet_base_borel_reader_knaster_transfer.md`, SHA-256
`BCD45E4CCC602D9374F7C7CEE1367AEFAF4813671632B3B50D9498EF0DC64460`.
The general sweet-base Borel-reader theorem, the unrestricted absolute
mixed single-Cohen theorem for `RO(P_omega1*H_full)`, and the stated
`L_top(I)` successor consequence pass this source-level review.

This is an independent mathematical audit of the written argument and
its identified inputs. It is not a proof-assistant verification or an
external peer-review certification. The final consistency repair is
not a conclusion of the audited source.

## New catalog input and transfer

I independently approved the exact sweet extraction source
`033859ACB2F12F1404993F51E62A2CB973857195162F30CBEA18C2589542613A`
in `audit_topological_sweet_common_clique_closed_cover.md`, SHA-256
`CB03FDED8ACC03CE4907CE8DC75805E36D78E4DCECC5CDF24B016015E2FC1519`.
The primary Definition 0.2(ii) and Lemma 0.3(2) of Roslanowski--Shelah
2006 were checked directly. The finite bundles address all earlier
cylinders, so sweetness's infinite subsequence suffices. Extraction
is dense below the compact-clique assertion, and ccc gives a catalog
that the actual reader-base generic can use.

I reread the pinned Borel-reader proof. Replacing its initial-Cohen
catalog by this sweet catalog is legitimate. Every other step only
uses the following facts:

* The reader code and the countable family of finite-depth compact
  envelopes belong to the reader-base extension.
* The remaining initial quotient is Knaster.
* The terminal forcing is full Hechler in the entire preterminal
  model, with no restriction on new bound functions.
* The output is Cohen over the original ground model, and its
  specified Boolean factor is retained.

No hidden countability, caliber, or Cohen assumption on the
reader-base forcing remains in those steps. In particular, an
uncountable common-clique witness for a whole depth-r envelope uses
one common set J_r; different r may use different uncountable sets.
Their intersection is never assumed uncountable. Compact-containment
edges are absolute between the reader-base and preterminal models,
so Knaster reflection applies to the fixed graph. The finite
parameters of the envelopes remain ground parameters even when
their infinite threshold function was chosen later.

The resulting old closed covers give a function t_c defined solely
from c and the old countable catalog. The nondecreasing-Hechler
stem-length lemma forces it to dominate the preterminal model. Its
proof is reapplied below every stronger cone, so this is a forced
conclusion, not merely the existence of one strengthening per target
function. Since t_c belongs to the Cohen extension M[c], Cohen
non-domination yields the required contradiction. The parameter-free
Borel ordinary/nondecreasing transport preserves the reader-code
model and the original specified output factor.

## Capture of an arbitrary specified factor

The new capture argument passes all of the needed quantifier checks.

1. Fixing the complete isomorphism from Cohen forcing to the given
   subalgebra fixes an actual binary name c. Its full-support Cohen
   property is therefore a consequence of that specified embedding.

2. In the entire preterminal extension, c is a terminal Hechler name.
   Countably many countable maximal antichains decide its bits. The
   forcing theorem and maximum principle select names for these
   antichains, including enumerations and labels, in the ground model.
   Their finite stems and real bounds form one real code rho. This is
   one fixed initial-forcing name, not a post hoc selection of a
   different code in each generic extension.

3. Ccc nice-name capture in the finite-support iteration supplies one
   countable eta and an equivalent P_eta-name for rho. All coordinate
   dependencies occur strictly earlier than the coordinate whose name
   is being read. Consequently the hereditary support argument given
   in the source is countable and bounded. Equivalently, after choosing
   countably many deciding conditions for rho, an initial stage above
   their explicit supports already contains them and their predecessor
   names. Standard harmless totalization of conditional real names
   does not change this conclusion.

4. Decoding rho in M[G_eta] produces actual conditions of its full
   Hechler forcing. Maximality reflects down: an old condition
   incompatible with every listed member would remain incompatible
   upstairs, contradicting maximality there. Old/full regularity also
   preserves these antichains in later preterminal extensions.

5. The proposed total Borel decoder is explicit. Obeying a fixed
   Hechler stem and bound is a closed condition on a real. The union
   of the label-1 condition-cones is Borel, and its characteristic bit
   defines a total output coordinate. Two incompatible Hechler
   conditions cannot both be obeyed by one real. A generic obeys
   exactly its filter's conditions, so the decoder has the stated
   value on the original canonical terminal generic b. Arbitrary
   nongeneric inputs are harmlessly assigned bits by the same formula.

These points establish a P_eta-coded total Borel reader for the
original c, rather than a replacement factor merely isomorphic to C.

## Actual initial stage and tail

The foundational countable-Hechler sweetness audit was reread.
I also rechecked Roslanowski--Shelah 2004, Theorem 4.2.4 and its final
paragraph, in the primary source:
<https://shelah.logic.at/files/95909/672.pdf>.
The extending presentation retains the old forcing as an open subset
with its original topology. This is the exact coherence used by the
countable finite-support limit argument. Thus every countable P_eta
supplies the required topologically sweet dense presentation.

The remainder P_omega1/P_eta is the actual finite-support iteration
of full Hechler forcings over that stage. Standard finite-support
preservation of Knaster applies. No terminal envelopes are commuted
or treated as a continuous chain. These two facts verify the general
theorem's hypotheses for every captured specified C, yielding the
whole Knaster quotient, including new uncountable quotient families.

## Exact successor consequence and scope

The `L_top(I)` consequence is correctly formulated. The countably
many Boolean values of rho's bits are captured in one complete
sweet subalgebra S with Knaster remainder. This suffices to repeat
the same decoding argument without an ordinal presentation of I.
It proves that all specified single-Cohen quotients of the full
Hechler successor are Knaster.

It does not prove `L_top(I*H_full)`: finding a sweet capture algebra
with a Knaster remainder after that successor is a stronger task.
Nor does it prove that arbitrary relative parameter algebras or later
amalgamation stages satisfy this hypothesis. The source explicitly
retains these obligations, so its resolution of the absolute actual
mixed-Cohen case does not overstate progress on the full Shelah
construction.

## Verified input hashes

All four source pins listed in the audited manuscript match the
current files:

* Sweet closed-cover extraction:
  `033859ACB2F12F1404993F51E62A2CB973857195162F30CBEA18C2589542613A`.
* Borel-reader transfer machinery:
  `CBA8FF92500AF9D20B629F7B5C6D4D4CF4C4CE0111B1F9A3D37936C50F9868DC`.
* Bad-quotient pair-matrix extraction:
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`.
* Countable full-Hechler sweetness audit:
  `3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.

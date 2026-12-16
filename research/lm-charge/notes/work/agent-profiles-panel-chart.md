# Localizing relative random charts to previously chosen conull sets

This is a weakening of the chart hypothesis in [prescribed chart forcing](prescribed-chart-forcing.md) §3. It uses the availability of **ordinary** binary products and of auxiliary successors with fresh random reals. It concerns the reduction to LM, not the construction of the chart charges.

## 1. The permissible random joins

For every chart c have one distinguished type of ordinary extension d above c (a single successor suffices). Give it a \(B_d\)-name \(G_{c,d}\) for a Borel conull subset of the fair-bit space. Copies under relabelling have the same names under the specified identifications. These sets may depend on the extension and need not be coded at c.

Retain the root, arbitrary ordinary products, relabelling, limit and support rules of the chart reduction. Restrict the random binary constructor as follows. For each input v above c require that it contain some such d above c, and that the relative random real induced in v by the designated complete embedding be **forced** in \(B_v\) to lie in \(G_{c,d}\). The two d's need not coincide or have any labels in common outside c. Require scalar charge consistency only on this restricted chart family.

Under these assumptions the same relative consistency conclusion follows. In the chart forcing Q, below c it is dense that some distinguished d over c belongs to the generic. Indeed take a fresh copy of d disjoint from the current chart outside c, then use the ordinary binary constructor. All the support and chain arguments use only the ordinary constructors and limits.

## 2. Proof of comparison

In forming \(D_+,D_-\) over c use only the restricted embeddings of §1. Their disjointness uses only the admitted random binary products. In the full two-step generic fix a distinguished d over c in the chart filter, and discard the null complement of the one interpreted \(G_{c,d}\), together with the nonrandom reals over the c-extension as in the original proof.

For a remaining t choose an iteration decision \((v,b)\) in the generic with v above d, and with a name y in \(B_v\) for t such that b forces randomness over c and membership in \(G_{c,d}\). These assertions hold in the chart algebra below b, since failure on a piece would persist to the full generic. Over v add a fresh independent bit i and a fresh random z. Define x to be y on b and \(i=1\), and z otherwise. The random z belongs to \(G_{c,d}\) with Boolean value one, since this set has a code in the v-extension and is conull there. The name x is everywhere random over c and has full support there by its \(i=0\) part. It yields an admitted embedding under §1. Below b with \(i=1\), the auxiliary extension forces the decision about x made previously about y. As in the original proof this implies that already b forces y to evaluate the corresponding bound \(D_\pm\) to true. Consequently \(D_+\) agrees with the given formula on the remaining conull set.

One can require a countable intersection of conull sets at d in this argument. One cannot merely give each later vertex v some unspecified conull set. The discard here is made once at d before localizing the arbitrary real t.

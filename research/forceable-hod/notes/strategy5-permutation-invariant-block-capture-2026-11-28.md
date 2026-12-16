# Permutation-invariant block capture

28 November 2026. Strategy 5. Local support and symmetry tests. These statements do not cover arbitrary dependent coding or a key with genuinely nonlocal support.

## 1. The invariant-statistic lemma

Let M contain p subseteq theta. Suppose an ordinal-indexed family of forcing blocks has the following properties on arbitrarily late intervals of theta many block indices.

1. Each block i has final data R_i and a statistic s_i(R_i) in {0,1}. The statistic is unchanged by all the permutations under consideration inside block i.
2. There are conditions q_i^0 and q_i^1 forcing s_i(R_i)=0 and 1, respectively.
3. Given a current condition, one can choose a fresh interval beta+[0,theta) and simultaneously put q_(beta+xi)^{p(xi)} into its blocks. This is a legal extension in the CURRENT M presentation.
4. The final universe can define s_i(R_i) uniformly from i and ordinal parameters. In particular the block identity must still be recognizable; no uniform internal ordering of its rows is required.

Then the conditions realizing such a coding interval are dense, and in any generic extension

    p={xi<theta:s_(beta+xi)(R_(beta+xi))=1}

for some ordinal beta. Thus p is OD. If the final universe is HOD(p), it is self-HOD.

Unbounded, nonuniform permutations INTERNAL to the blocks do not change this argument. The information is stored in an invariant statistic of each recognizable block. If the permutation also destroys the block identities or their actual order, that is a different hypothesis and the displayed decoder is not available.

## 2. A Boolean sufficient condition and its limitation

For a block Boolean algebra B_i and group Gamma_i, a nonzero nonunit b_i in the fixed algebra B_i^{Gamma_i} supplies two incompatible invariant outcomes: its generic filter contains b_i or its complement. The conditions b_i and not-b_i force those outcomes.

This yields Section 1 only if the final supplied data really determine membership of b_i and the b_i/decoders are uniformly available from ordinals. Membership is invariant on the actual Gamma_i-orbit of a generic filter. It need not be determined by a COARSER unordered row set, especially when permutations not belonging to the old Gamma_i are allowed. Nor may the choice of b_i silently use p. These are explicit decoding conditions, not consequences of Boolean nontriviality alone.

## 3. Small anonymous blocks still capture the key

Take a block of mu<lambda many independent Add(lambda,1) rows, lambda regular, with less-than-lambda support. Let the designated bit be coordinate 0 of each row. A legal condition can prescribe that bit in EVERY row of the block, either always 0 or always 1.

The statistic

    s(R)=1 iff every row in the anonymous block has designated bit 1

is invariant under every internal row permutation. The all-1 and all-0 conditions force its two values. Thus no enumeration of the rows is needed to decode a bit.

For theta<lambda many such small blocks, their total support is still below lambda provided the block sizes are bounded below lambda, as follows from regularity. More generally one uses whatever fresh-array legality the actual support rule provides. The resulting monochromatic-block coding is a concrete instance of Section 1.

The same argument works for other row forcings whenever a uniformly detectable property has designated conditions forcing its two values and all rows of a small block can be prescribed simultaneously.

## 4. Large symmetric blocks evade the statistic by losing OD rows

Now let I have size at least an infinite regular lambda, and let a block be the less-than-lambda-support product of identical nontrivial factors indexed by I. Suppose the old group contains all permutations of I.

For any two conditions u,v, an old permutation moves the row support of u off the row support of v, since both supports have size below lambda. Their images are compatible. Thus this permutation action itself witnesses weak homogeneity. Its fixed complete Boolean algebra is {0,1}: a nontrivial fixed Boolean element would supply incompatible positive conditions whose permuted images could not be made compatible.

This supplies a genuine boundary to the invariant-statistic test. In this large-block presentation there need not be two variable invariant ordinal-valued outcomes at all.

But it also excludes ordinal-definable NEW row generics. More directly, suppose the factor generics x_i are forced pairwise distinct and some condition u forces x_i to be uniquely defined from ordinals. Choose j outside u's row support and different from i. Swapping i,j makes u and its image compatible. At a common extension the same definition would select both x_i and x_j, a contradiction.

The argument allows a set parameter a whenever its forcing name is fixed by the swap. Therefore, in a class product with unbounded such blocks and bounded-support names, every given set-key name is fixed by the permutations of some high block. A new row in that block is not OD from that key, and the final universe cannot be HOD of that key.

## 5. Preservation through later coding is a real requirement

Section 4 applies after later coding only when the permutations extend to the full forcing, still fix the chosen key name, and preserve the fresh-copy compatibility argument. Coding that breaks those conditions may make the rows OD; it cannot be analyzed by simply retaining the old symmetry claim.

Thus the checked alternatives are narrow but useful. Small recognizable symmetric blocks can still code a key through their invariant statistic. Large homogeneous blocks can eliminate that statistic, but with preserved fresh-copy symmetry they also keep new rows non-OD from any bounded-support key. A viable dependent construction must exhibit exactly where its nonlocal key or altered coding escapes these support/decoder hypotheses while still controlling every ground.

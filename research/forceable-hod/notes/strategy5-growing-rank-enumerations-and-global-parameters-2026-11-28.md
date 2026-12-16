# Growing-rank enumerations and a global HOD parameter

28 November 2026. Strategy 5. Elementary bounded tests for the remaining nonuniform-index construction. These do not exclude all dependent class constructions and do not produce a counterexample.

## 1. A generic parameter cannot hide an old defect through an OD name

Let E satisfy ZFC, let Q belong to HOD^E, and let G be Q-generic. Suppose tau is an ordinal-definable Q-name in E and F=tau^G. Then

    E[G]=HOD(F) implies E=HOD^E.

Proof. Fix x in E. The hypothesis gives a formula and ordinal parameters defining x uniquely from F in E[G]. Some q in G forces that check x is the unique such object with tau as parameter. In E, define x to be the unique y such that q forces this formula and uniqueness for check y and tau. The forcing relation is definable from Q. Also Q and tau are OD, and q is OD because Q belongs to HOD^E. Thus this is an ordinal definition of x in E. Since x was arbitrary, E is self-HOD.

No homogeneity is used. In particular, the canonical generic-filter name is OD from Q, so E[G]=HOD(G) implies that E is self-HOD whenever Q belongs to HOD^E.

This applies to a single new generic used to permute arbitrarily complicated rank blocks, provided the NAME for the total proposed key remains OD in E. A nonuniform permutation evaluated at G can be non-OD in the extension, but that alone does not bypass the lemma. To start from a nonself E, the forcing or the key name must retain old non-OD information.

## 2. Independent keys on unbounded rank blocks do not yield a set parameter

Work over L with a progressively closed independent class product of Cohen forcings Add(kappa,1), at an unbounded definable class of separated regular cardinals kappa. Use a standard set-support or Easton-support presentation for which the extension and all one-coordinate deletions satisfy ZFC, every set name has bounded hereditary support, and factorization at each coordinate holds. These are the exact product hypotheses used below.

At coordinate kappa let g_kappa be its generic. Choose a canonical constructible family of pairwise distinct rows

    (a_(kappa,xi):xi<kappa)

of subsets of a larger ordinal. Their ranks can be made to increase with kappa. Partition the indices canonically into kappa many pairs, and let pi_g interchange a pair exactly when its corresponding generic bit is 1. Define the indexed row block F_kappa by applying this permutation to the old family.

Every individual row value is constructible and therefore OD. The unordered block of values is constructible and OD. But the actual indexed block F_kappa recovers g_kappa, using the canonical row labels and pair partition.

Fix any set p in the class extension V. Choose kappa above the hereditary support of a name for p, and let W be the model obtained by deleting coordinate kappa. Then p belongs to W, V=W[g_kappa], and the literal old coordinate forcing remains weakly homogeneous in W. If g_kappa were ordinal definable from p in V, weak homogeneity would place it in W, a contradiction. The same is true of F_kappa because it defines g_kappa by an ordinally definable rule. Hence

    V != HOD(p) for every set p.

Thus memberwise OD data at all higher ranks do not suffice. Class-many independent hidden enumerations leave class-many independent non-OD defects, even though the unordered data are fully OD.

This is a representation of the standard independent-tail obstruction as an enumeration problem. It is not an all-ground counterexample because it fails the forceable-HOD hypothesis.

## 3. Sharing one independent key preserves the coded ground

At the other extreme, start with a self-HOD model E and form E[p] by an independent set forcing. Defining permutations of rank blocks from p, even at a proper class of increasing ranks, does not change the fact that E is a self-HOD set ground of E[p]. Arbitrarily complicated displayed enumerations do not alter the underlying extension.

The recovered hidden-permutation note gives an explicit version in which a different ground D loses the row decoder while E retains it. Therefore one cannot infer all-ground control from the existence of a designated ground with an exposed index defect.

If E is instead nonself and one tries to make the new permutation key global, Section 1 blocks the attempt whenever its name and forcing are old OD. Encoding an old non-OD key into that name escapes the lemma, but leaves an additional old dependency that must itself be handled in deeper grounds.

## 4. What remains after these tests

A candidate must have neither independent high index keys nor a single independent key over a self-HOD coded base. It must carry dependent old non-OD information in the names or presentations while allowing each universe to have a set-sized global HOD parameter. Passing to a deeper ground must remove the current decoder and expose that old information, including in grounds incomparable with the intended chain.

The finite tower construction proves that such dependencies can be coordinated for set-many prescribed levels. This note gives no class-length continuation and no exclusion of other self-HOD grounds. In particular, it does not justify replacing a set-sized package of names by a uniformly definable class package.

## 5. Bare nonuniform enumeration is only a reformulation

For any ordinal-set parameter p subseteq theta in any model, choose a canonical OD family of distinct ordinal-coded rows indexed by theta times {0,1}. Swap the two rows of pair xi exactly when xi belongs to p. The resulting enumeration F_p and p are interdefinable using only ordinal parameters. Its unordered range and every row are OD regardless of p.

Place the canonical rows above any chosen ordinal to obtain the same representation at arbitrarily high ranks. Hence every model V=HOD(p) already admits nonuniform enumerations of OD row sets on arbitrarily high rank blocks. This condition alone adds no restriction to the original hypothesis and cannot control other grounds.

What matters for a construction is the name, forcing, and ground-deletion behavior of that enumeration. In particular, a canonical re-enumeration of the OD row values need not recover the actual positions chosen using p.

# Exact density of the full unary counting law

Let N be a nonstandard PA model, let d in N be nonstandard, and let D=[0,d) in N. Consider all unary arithmetic formula tests on a uniform element of D, with arbitrary N-parameters, and take their probability algebra (quotient by standard-part distance zero and metric completion). It is homogeneous of density

    λ = |[0,2^d) in N|,

where the cardinality is external. Thus its measure algebra is isomorphic to the fair-coin algebra on λ bits by Maharam's theorem. This computes the cost of representing the entire law; one selected trace of a generator can require far less.

All the formula tests are internally bit-coded subsets of D by PA bounded coding (induct on the length being coded, for each fixed formula). Every such subset is a formula test by using the bit-code as parameter. This gives the upper bound λ.

For the lower bound on every positive component E of the completion, put p=μ(E)>0. Choose an internal A with μ(A△E)<p/32. Its internal cardinal m exceeds d/k for some standard k. Inside N build a binary code of length m by greedily selecting the least remaining word and deleting the Hamming ball of radius floor(m/4). This is finite arithmetic and PA proves the following estimates. Each deleted ball has size at most 2^(m/4)(3/2)^m, by bounding the binomial sum up to m/4 using the binomial expansion of (1+1/2)^m. This is at most 2^(7m/8) (clear denominators and take eighth powers). Thus at least 2^floor(m/8) words are selected, with pairwise distance greater than m/4. These estimates can all be expressed with integer powers and floors in PA.

Externally the initial segment of length 2^floor(m/8) has cardinality λ. Indeed d is at most a fixed standard multiple of floor(m/8), so every d-bit word can be split into a fixed finite number of blocks of that shorter length. The reverse inequality is immediate. Enumerate A internally in increasing order and use the selected words to specify internally coded subsets B of A. Two distinct such B differ on measure at least μ(A)/4. After intersection with E their distance is still at least μ(A)/4−μ(A minus E)>p/8. Consequently the algebra below E contains λ uniformly separated elements and has density at least λ. The metric completion has density at most λ, as does every metric subspace, giving equality throughout.

For the random-lift construction take d=2^h in N. The exact size parameter is the external cardinality of the internally bounded segment [0,2^(2^h)), which lies between |SSy(N)| and |N|: truncation at nonstandard length gives representatives for every standard trace, and the segment is contained in N. If N has minimum possible infinite size |SSy(N)|, these cardinals coincide. For uncountable λ any fair-product representation of all these tests requires at least λ bit coordinates, by metric density, and λ suffice. At λ=ℵ₀ one ordinary fair random real suffices. The representation is in the probability algebra; it implies no uniform computability or B-coded reading of its events.

Classification input: [Fremlin, Measure Theory, Chapter 33](https://www1.essex.ac.uk/maths/people/fremlin/cont33.htm).

## Arbitrary internal weights

Give D any internally coded rational probability vector and sort its entries in decreasing order in N. For each standard n ≥ 2 let kₙ be the least internal number of leading entries of total mass at least 1−1/n. Write A for the completed probability algebra of all internally coded tests. Then

    max(ℵ₀, density(A)) = max(ℵ₀, supₙ |[0,2^(kₙ)) in N|).

For the upper bound, truncating a test to the leading kₙ entries costs at most 1/n in the probability metric. The union over standard n of these truncated test spaces is dense.

For the reverse bound it suffices to treat nonstandard k=kₙ, holding n standard. Discard the first floor(k/2) entries. The remaining mass exceeds 1/n by minimality of k, and each remaining entry weighs at most 2/k by the decreasing ordering. Greedily accumulate successive entries into disjoint blocks, ending each block as soon as its mass reaches 2/k. Completed blocks have mass between 2/k and 4/k, and the leftover mass is below 2/k. Thus the number m of completed blocks is at least k/(4n)−1. Take the internal binary Hamming code from the uniform case on these m blocks. Distinct words select unions of blocks at internal distance greater than (m/4)(2/k), whose standard part is at least 1/(8n). There are at least 2^floor(m/8) words; externally this cardinal is at least |[0,2^k) in N| by splitting k-bit strings into a fixed standard number of shorter blocks. This gives the lower bound at each n. No claim of homogeneity is made for the weighted algebra.

If SSy(N) is uncountable, the full weighted law is separable **exactly when the standard-rank entries carry all the mass**. Indeed, any nonstandard kₙ supplies at least |SSy(N)| separated events by the formula and truncation of real codes at kₙ. If all kₙ are standard, their finite sets exhaust the unit in measure, giving a purely atomic separable algebra. Conversely, full mass on the standard-rank entries puts every threshold strictly below the mass of some finite prefix. In particular an internal reweighting with a diffuse part of positive mass cannot give a separable full law over such a model. For a minimum-size realization with |N|=|SSy(N)| uncountable, the density in that case equals |N| even for nonuniform weights.

In the separable case a name realizing the full law is forced to equal one of countably many particular elements of N: the countable join of the Boolean values of those equalities is one. The generic filter decides a member of this ground-model maximal antichain after zero values are discarded. Consequently its Skolem hull over N adds no element. This uses the full law including equality tests with old parameters.

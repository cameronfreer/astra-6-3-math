# Total projections for Mahlo degrees

Fix the strongly critical base I. The coordinates are <I and the degrees are <Γ(I), the next strongly critical ordinal. The programs below operate on finite ordinary Veblen terms, relative to the ordered strongly critical letters occurring in their inputs. They do not require the partial shifted normal form of 3.1. They give a replacement for the numerical inverse in 3.2, agreeing on hereditary printed forms, and recover the [forward label rank](Threshold-rank.md) from the segment test on the entire degree domain. This is a repair of the numerical operations. Its use in a ψ-term still requires the formation, hull and comparison arguments for that term. [Arai, Definitions 3.1–3.4](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem1)

## Reading a degree in base I

In the ordinary Cantor sum for x, write each exponent e as I·q+r, r<I, by ordinal left division. Group consecutive summands with equal q. Since I=ω^I these groups are exactly the base-I monomials I^q with their coefficients: the coefficient is the sum of the corresponding ω^r terms with their original finite multiplicities, and is <I. This supplies every head, tail and segment in 3.2(1) even when the shifted Veblen name for a monomial is missing. For a printed hereditary input these are exactly its old heads, tails and segments. In particular a shortest segment includes the whole coefficient at its last position.

Base-I division itself has a finite algorithm in ordinary Cantor syntax. To divide e by I, split its Cantor sum at exponents β<I. For each retained exponent β≥I replace it by the unique δ with I+δ=β. Keep multiplicities. The resulting sum is the quotient, and the discarded suffix is the remainder. Left subtraction uses cancellation of the common leading Cantor summands. A principal epsilon letter has ordinary Cantor exponent equal to that letter; this operation returns the existing letter as data, without recursively unfolding an equation at the same letter.

For a label using the coefficient convention of 3.4(1), require the nontail coefficients to be one. Its tail coefficient also must be one when its last monomial P=I^q satisfies q=P. Indeed in the old domain q<P is precisely the ordinary shifted-exponential case with b=1; q=P is the higher-index case. This extends the coefficient predicate without declaring an undefined shifted index for a new monomial. The singleton cycle uses I^(I+1), I+1 and 1: all coefficients are one, and all their monomials have q<P. The cycle thus survives the numerical-domain check. [Direct substitutions into 3.25](Label-repair.md)

Two boundary examples distinguish different reasons the old shifted syntax is partial. The monomial φ₁(I+1) has unshifted index 1, but I+1 is strictly between I·1 and I·2. The monomial P=φ_I(I·2) has an argument of the required divisible form and its ordinary index is already I. It lies below Γ(I), exceeds I·2 and is fixed by every φ_j with j<I. An equality P=φ_j(I·u) at such a j would give I·u=P by injectivity, hence u=P because I·P=P. This would violate the strict argument condition. Permitting remainders in the arguments alone would therefore still miss degrees. Ordinary Veblen notation includes both examples.

## Computing a floor in an ordinary Veblen range

For any j and degree x compute V_j(x), the greatest a with φ_j(a)≤x, or a separate empty symbol if no such a exists. Read the leading ordinary principal h of x. A greater additive principal cannot be ≤x because x is below the next larger power of ω. For x=0 return empty.

* For h=φ_i(v) in canonical ordinary form with v<h, return v when i=j. When i>j return h, since φ_j(h)=h. When i<j recur on v. Every member y of the range of φ_j is fixed by φ_i, so y≤φ_i(v) iff y≤v by strict increase of φ_i.
* For a strongly critical letter G, return G if j<G, return 0 if j=G, and return empty if j>G. Here φ_G(0)=G and φ_j(0)≥j.

The only recursive case moves to a proper argument. A nonempty answer satisfies φ_j(a)≤x<φ_j(a+1), while an empty answer means x<φ_j(0). Thus the computation gives a certificate even at missing shifted values. The ordinary Veblen shape at a principal and comparison of its index and argument are the standard term operations. [Freund and Rathjen, §4 on Veblen terms over ordered letters](https://doi.org/10.1007/s00029-023-00879-2)

## Extending the inverse, including its value at one

Write r=ω^j and T_r(p)=φ_j(I·p), as in 3.1. First compute a=V_j(x) and divide it by I to obtain quotient b. If the Veblen floor was empty return J_r(x)=0. Otherwise use

    J₁(x)=b,                         when j=0,
    J_r(x)=b if b≥2, else 0,        when j>0.

For p≥2, strict increase and the division inequalities give p≤J_r(x) iff T_r(p)≤x. For the threshold p=1 the right side is T₁(1)≤x when r=1, and T_r(2)≤x when r>1. The last adjustment is needed for conservativity on the old domain. For example T_ω(1)=φ₁(I)=I, but the printed inverse at distance ω of I=T₁(1) is zero. Using the unadjusted quotient at this point would change an already defined value.

Here is why the correction covers *every* old boundary case. At r=1 the canonical exponential I^v projects to v, and a higher canonical monomial h projects to h since it is an epsilon number above I. For r>1 indecomposable, the hereditary inverse at a principal monomial never gives exactly 1. Induct on the hereditary head h=T_s(v). For s>r the projection returns h>1. For s=r the argument v is at least two: φ_j(0)<I and φ_j(I)=I for 0<j<I, whereas a canonical higher base-I monomial is above I. For s<r one has r−s=r, and the overshoot is zero at v=0 or recurs at the strictly smaller head of v. Thus the old inverse takes values zero or ≥2. On hereditary inputs the [positive-threshold adjunction](Threshold-rank.md) gives agreement at every p≥2, hence equality of the outputs even at the bottom. Projections of arbitrary nonzero data at a positive distance use their head; every nonzero threshold involved above is a base-I monomial, so replacing x by its base-I head gives the same result.

For d>0 expand d=r₁+⋯+r_k into nonincreasing indecomposable summands, with finite repetitions. Apply J_{r₁},…,J_{r_k} in that order, calling their composite J_d. Set J₀ to the identity. On old hereditary principal inputs this agrees with the printed overshoot recursion by the [composition law for projections](Label-repair.md). For clarity, the law also follows by peeling the current principal index s: a smaller first summand leaves a higher-index head unchanged, an equal one exposes its argument (use its head for the next positive distance), and an overshoot calls the remaining distance on that smaller head. If a larger indecomposable r absorbs s<r, the remaining distance at that step is still r. The input at an exhausted distance is returned unchanged.

Define L_r(0)=0, L_r(1)=T_r(2) when r>1, and L_r(p)=T_r(p) in the other positive cases. Compose L in the reverse application order to J, so the outermost L is L_{r₁}. We obtain, for all degrees x,p,

    p≤J_d(x)   iff   L_d(p)≤x.

In particular J_d is monotone, L_d(J_d(x))≤x without a bottom exception, and for p≥2 one has L_d(p)=T_d(p). For d>0 at p=1 the boundary is T_d(1) if d is a successor and T_d(2) if d is a limit. At zero L is an auxiliary adjoint; this does not identify the paper's T_d(0) with zero. Composition for arbitrary added distances follows also on the extended domain. If r<s are indecomposable, the smaller forward shift fixes T_s(p) for p≥2: it is an epsilon number above I fixed by the lower ordinary Veblen index. The same holds for L_s(1)=T_s(2). Thus L_r∘L_s=L_s, including at zero. This implements exactly the deletion of lower trailing summands in ordinal addition and yields J_{d+e}=J_e∘J_d.

## Rank, change of base, and the new inputs

At a cutoff c the rank is zero for an empty suffix and is f(c)+1 at a last occupied c. Otherwise, with e the next occupied position strictly above c, set R_c=f(c)+T_{e−c}(R_e), taking the value at an omitted c to be zero. For every ordinary degree x<Γ(I) the segment test in 3.4(2), using J at its recursive call, now satisfies

    f<ᶜx    iff    R_c(f)≤x.

At a nonterminal step the later suffix is nonempty and has rank at least two. The induction and the adjunction therefore require a segment of x greater than f(c) ending in a base monomial at least v=T_{e−c}(R_e). The largest such prefix before the size test is the truncation retaining exactly the monomials of x at least v, or zero if there are none. Write x=v·b+w, w<v. Its truncation is v·b: a monomial I^q≥v=I^s equals v·I^(q−s), and the smaller monomials form a suffix <v. Now v·b>f(c) iff f(c)+v≤x, since f(c)+v is the least left multiple of v strictly above f(c). This proves the equivalence. The proof neither assumes monotonicity of the old partial inverse outside its domain nor requires the computed rank to satisfy the entry restrictions of a label; the rank is a degree.

For example J_ω(φ₁(I+1))=0, J_ω(φ₁(I·2+1))=2, and J_ω(φ_I(I·2))=φ_I(I·2). The singleton f(ω)=1 passes the extended tail test at the last two degrees and fails at the first: its threshold is T_ω(2). In particular the extension includes new nonzero inverse computations.

For change of base, relabel the distinguished strongly critical I by a smaller strongly critical Λ while fixing the input's other strongly critical letters, all assumed <Λ. The map on ordinary terms preserves order, addition, products and the Veblen functions. The two defining inequalities for V_j(x) identify its image with the floor at the transported index and input, and left division transports by uniqueness. The split at the integer two, base-I grouping, coordinate differences and rank recursion consequently commute with this map. This is an extension of the base-transport calculation to the missing degrees. Reading division and floors in the displayed finite syntax introduces no new strongly critical atom beyond the data and base. For the two-sorted field hull one may therefore use the [ordinary degree-code support test](Guard-repair.md). The order of newly admitted ψ-terms, stability reflection and the two proof-ordinal bounds require additional arguments.

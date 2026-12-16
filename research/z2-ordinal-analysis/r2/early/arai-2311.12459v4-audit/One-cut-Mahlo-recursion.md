# One stationary cutoff per tested point

The [finite profile calculation](Finite-Mahlo-profiles.md) leaves a single ordinal λ₀ at a tested point. At coordinate zero the definition identifies this ordinal as a first failed stationarity test. This gives a replacement for the semantic recursion of 3.8 at any fixed positive stability level i; the outer construction of stage hulls from earlier stages is retained. Use the ordinary scalar-query extension with ordinary Veblen-closed initial hulls, and fix the label universe and the version of stationarity being compared. [Arai, Definition 3.8](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem8)

At stage a, put A_π=C_a(π). Let χ_π:A_π→B_π be its ordinary ordinal compression onto [0,B_π), with distinguished base ι_π=χ_π(I). For a nonempty legal label f with field in A_π, its numerical rank R₀(f) belongs to A_π. This follows from the finite forward calculation and constituent closure. The empty label has rank zero. Let L stand for the eligible base class (including regularity when the chosen repair requires it).

Induct on π. For a label f define a set of smaller points X_f⊂π using only the cut values already constructed. If f is empty take X_f=L∩π, even at points where the stage parameter is unavailable. For f nonempty use those η∈L∩π for which a and every member of the field of f belong to A_η and which satisfy

    χ_η(f(c)) < profile(ι_η, B_η, λ₀(η), χ_η(c))
        for every c in the support of f.

Here profile returns the cut at the indicated coordinate by the finite descending computation. The comparisons use the compression at η; substituting the compression at π could change the numerical cut. For π outside L or with a unavailable, declare its scalar memberships false and keep the empty-label convention. Otherwise set

    λ₀(π) = min( {B_π} ∪
        {χ_π(R₀(f)) : f legal, fld(f)⊂A_π and X_f fails the reflection test at π} ).

The empty f is included in this minimum when its reflection test fails. For the strengthened stationary witness operation the same formula uses that operation's hull cutoff in testing X_f at π. This is set-theoretic recursion; the minimum itself is not proposed as an effective term comparison.

To verify it, assume agreement of the smaller-point cuts. Then X_f is exactly the restriction of the original finite-label class to π by the [coordinate calculation](Finite-Mahlo-profiles.md) and the definition as an intersection over the support. At zero the lower prefix in 3.8(2) is always empty. With π∈L its antecedent is satisfied for the empty prefix, and conversely g=empty supplies every required test for f. Thus a scalar ξ∈A_π is accepted at zero exactly if there is no failing f with R₀(f)≤ξ. Taking the indicated minimum gives precisely the endpoint of that initial interval in χ_π-coordinates. The successor and limit equivalences now give all the same-point scalar memberships. Induction proves equality of every finite-label class, including empty labels. The candidates in (7) are consequently unchanged. Outer induction on a then gives the same stage hulls and labelled collapse values when the other clauses are identical. For the hereditary test universe one may first use the [conservative extension to scalar queries](Limit-coordinates-in-the-collapse.md).

This reduces the set-theoretic interpretation to one stationary cutoff for each eligible (a,i,π), followed by arithmetic on finite Veblen terms and the finite field of a proposed label. The existence and identification of those cutoffs, reflection at smaller points and the proof reductions on recursive names have different logical strength from the arithmetic step. In particular this reduction alone does not establish a well-order notation for the proof ordinal of full second-order arithmetic.

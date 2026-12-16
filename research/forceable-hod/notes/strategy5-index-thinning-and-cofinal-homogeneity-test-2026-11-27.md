# Index thinning, quotient indices, and cofinal homogeneity

Date: 2026-11-27. The interval criterion and cofinal-homogeneity implication below are direct arguments. They do not establish the original implication in ZFC.

## 1. A ground can retain no infinite subfamily of the proposed indices

Let E satisfy the Continuum Coding Axiom and contain an ordinal-definable L-fresh row h subset lambda, with lambda regular uncountable. Such an E is obtained by starting with a Cohen row over L and applying the high coding construction described in the preceding note. Let x,y be mutually Cohen-generic reals over E. Put

    s = x xor y,
    V = E[x,y] = E[s,x],
    D = E[s].

The linear change of the two Cohen coordinates gives the displayed product presentation. Thus x is Cohen-generic over D; D is a countable-forcing ground of V. Preservation of the high continuum codes and homogeneity give HOD^D=E. Also V=HOD(x,y), while E is a self-HOD ground of V.

For i in {0,1} and n<omega, put a_(i,n)=h symmetric-difference {2n+i}. Define a row R_(i,n) to be a_(i,n) if the corresponding bit is zero, and its complement in lambda if that bit is one; use x(n) for i=0 and y(n) for i=1.

All these rows are distinct. Each is L-fresh and individually OD in D, since it equals one of two objects OD from h and ordinals. From any selected row and h, one uniquely recovers its label (i,n) and its orientation bit.

Claim: no infinite subset S of the set of these rows belongs to D.

If S belonged to D, decode its set of labels A subset {0,1} times omega in D. Its projection B to omega is infinite. For each n in B choose the least available i. If i=0, the orientation gives x(n). If i=1, the orientation gives y(n), and the known s(n) gives x(n)=y(n) xor s(n). This defines x restricted to B in D. But the restriction of a Cohen real over D to any infinite B in D is Cohen over D, hence is not in D. Contradiction.

This rules out internally indexed infinite thinnings as well as unordered infinite subfamilies. It includes all OD or HOD-closed choices of the thinning. It is stronger than failure of one particular canonical selection rule.

In contrast, encoding s by the same two-choice row scheme produces an indexed family F(s) in D which is not in HOD^D: F(s), together with OD h, recovers s. Every finite prefix belongs to E. Therefore the index defect exists in the ground, but it is a new quotient combination of the proposed indices, not a thinning of them.

Scope: this is an illustrative local model, not the coordinated compressor construction. It retains the self-HOD ground E and does not give an all-ground counterexample.

## 2. A sufficient interval condition: include quotient indices

Let V=E[G] by a complete Boolean algebra B in E. For each complete atomless subalgebra A in E, let H_A=G intersect A. Suppose the library contains an indexed object F_A in E[H_A] such that, using fixed parameters in E, F_A determines H_A. Then F_A is not in E.

If A is weakly homogeneous in E, HOD of E[H_A] is contained in E. Therefore F_A is not in HOD of E[H_A]. This proves a genuine indexing witness in that intermediate model. If the individual row options are additionally OD in that intermediate model, the non-OD information is entirely in their selection/indexing.

This criterion handles the XOR ground in Section 1 by including its quotient index s. A library consisting only of restrictions of x and y does not satisfy it. For all intermediate grounds in one interval, the requirement is closure under the relevant complete-subalgebra generic traces, not merely closure under coordinate restrictions.

For grounds outside this interval, the criterion does not apply until a common lower ground and the corresponding actual forcing presentation have been supplied. Downward directedness supplies common lower grounds abstractly, but does not transfer a fixed library's codes, homogeneity, or decoder into those new presentations.

## 3. Why cofinal ambient homogeneity is too strong

Here is a sufficient condition for a POSITIVE answer to the original question, rather than a counterexample construction.

Assume V=HOD is set-forceable. Suppose that for every ground D of V there is a ground K contained in D such that V is a weakly homogeneous forcing extension of K. Then HOD^V is itself a self-HOD ground of V.

Proof: weak homogeneity gives HOD^V subset K subset D. Thus HOD^V is contained in every ground. In the forceable-HOD prong, HOD^V is a ground, and HOD of any ground is again a ground of V. In particular HOD^(HOD^V) is a ground of V. The established containment gives

    HOD^V subset HOD^(HOD^V) subset HOD^V.

Hence equality holds, proving the claim.

The HOD-ground and ground-invariance facts are the ones used in Hamkins--Yao, *The Contingent HOD Dichotomy*, Theorems 7 and 16 and their proofs:

https://arxiv.org/pdf/2611.19573

Consequently, a downward-cofinal family of homogeneous forcing presentations of the WHOLE V cannot support the intended counterexample. This remains true if the bases vary and no original global parameter was explicitly placed in the mantle. The homogeneity itself places HOD^V there.

Homogeneity in an outer collapse extension is not the premise. Nor is a bound on a final quotient alone a presentation of the whole V over K.

## 4. Remaining requirement

To use quotient symmetries without the obstruction in Section 3, the symmetries must establish non-ODness inside each relevant ground D without making V homogeneous over a downward-cofinal family of their bases. Later coding may break the old symmetries, so preservation must be checked at D itself. The quotient index can depend on D; the XOR example shows why that dependence is substantive.

No construction here supplies such quotient indices and internal symmetries for every ground. The thinning counterexample rules out one simple transfer rule, and the cofinal-homogeneity theorem rules out one overly strong repair.

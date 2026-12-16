# A local nonrigidity criterion for ground-dependent index witnesses

Date: 2026-11-27. The cofinal-class application is conditional: no class construction satisfying its hypotheses has been produced. This changes the proposed algebraic target; it does not assert that the existing selector/compressor already has the new property.

## 1. A generic filter that no old parameters can define

Work in a transitive model E of ZFC. A complete Boolean algebra A is nowhere rigid if every positive principal algebra A|q has a nonidentity automorphism.

If A is nowhere rigid and H is E-generic for A, then H is not definable in E[H] from any finite tuple of parameters in E and ordinals. In particular H is not OD in E[H].

Proof. Suppose H has such a definition. By the truth lemma choose q in H forcing that the canonical generic filter is the unique object satisfying the defining formula with the stated old parameters. Choose a nonidentity automorphism pi of A|q and extend it to A by the identity below the complement of q. Then pi fixes q and the canonical names of all old parameters. Applying the automorphism lemma to the defining assertion shows that q forces both the canonical generic and its pi-transform to satisfy the same unique definition. Hence q forces these two filters equal.

Choose b<=q moved by pi. A nonzero part of the symmetric difference of b and pi(b) lies below q and forces the generic filter to differ from its pi-transform. This contradicts the preceding forced equality.

The proof also shows that a condition forcing the canonical generic to be definable from old parameters must have a rigid principal algebra. No converse from rigidity to definability is used.

For the standard algebraic equivalences, see Fremlin, *Measure Theory*, 384H--I. Nowhere rigidity is equivalent to a nontrivial automorphism supported by every positive element, and to the existence of two disjoint isomorphic positive sub-cones in every positive cone:

https://www1.essex.ac.uk/maths/people/fremlin/chap38.pdf

## 2. Every nontrivial intermediate in a controlled interval

Let B be an atomless complete Boolean algebra in E. Assume that every unital atomless complete subalgebra of B is nowhere rigid. Then for every E-generic G, every intermediate model

    E proper-subset D subset E[G]

is nonself-HOD.

By the intermediate model theorem D=E[G intersect A] for a complete subalgebra A of B. If G intersect A contains an atom, the extension is E, contrary to the strict inclusion. Thus it contains a, the complement of the join of all atoms of A. Work with A|a.

To apply the stated unital hypothesis, form the complete atomless subalgebra

    A' = (A|a) times (B|not-a)

of B, omitting the second factor when a=1. By hypothesis A' is nowhere rigid, so its principal algebra A'|a=A|a is nowhere rigid. Section 1 gives a non-OD generic filter in D.

More explicitly, choose an E-enumeration e:theta onto A|a, and code the generic by

    I_D = {xi<theta : e(xi) belongs to the generic}.

If I_D were OD in D, the filter would be definable in D from e and ordinals, contradicting Section 1. Thus I_D is a ground-dependent non-OD index. The enumeration e need not itself be OD in D.

This conclusion does not assert HOD^D subset E. Local nonrigidity is enough to obstruct a definition of the WHOLE generic, without deciding all ordinal statements as weak homogeneity would do.

## 3. Using individually OD rows as carriers

Suppose D additionally contains an OD set h subset lambda, where lambda>theta is infinite. For each xi<theta use the two OD row options

    h symmetric-difference {xi},
    lambda minus (h symmetric-difference {xi}).

Choose one option according to I_D(xi). The resulting indexed family F_D belongs to D, all its individual rows are OD in D, but F_D is not OD in D: h and F_D uniformly decode I_D.

If h is L-fresh, every row option is L-fresh as well. In a forceable-HOD universe with a sufficiently high supply of such rows, the earlier quantitative theorem can ensure that h is already in HOD^D. In this use that theorem helps: non-OD information is placed in the index, not in the high individual rows.

Neither h nor I_D is required to be the same for different grounds. No global HOD parameter is thereby put in the mantle.

## 4. A precise conditional all-ground criterion

Suppose a class F of grounds of V has these three properties:

1. For every ground D of V, some E in F is contained in D.
2. Every E in F has a strictly smaller member E' in F below it.
3. For every E in F, V is an E-generic extension by an atomless complete Boolean algebra B_E for which every unital atomless complete subalgebra is nowhere rigid in E.

Then every ground of V is nonself-HOD.

Given D, choose E subset D from (1), then E' proper-subset E from (2). Now E' proper-subset D subset V, so Section 2 applies to the interval over E'. This handles grounds originally incomparable with any one chosen construction base.

The criterion is substantive but not a construction. In particular, the class F cannot be replaced by a set-sized downward-cofinal family under strong downward directedness of grounds. The forcing sizes, cofinal capture, and preservation of the algebraic property must all be established.

Unlike replacing (3) by weak homogeneity of the entire extensions, this proof does not put HOD^V inside every E. Therefore the earlier cofinal-homogeneity argument producing a self-HOD bedrock does not follow from this proof. No claim is made that the stronger all-subalgebra hypothesis has no other obstruction.

## 5. What remains at the higher selector interface

The previous target required each atomless complete subalgebra to be isomorphic to the whole algebra. For the direct index-witness argument, it would suffice instead to preserve a nontrivial local symmetry in every positive cone of every atomless complete subalgebra.

By 384I this can be witnessed by an isomorphism between two disjoint positive sub-cones of the quotient algebra. It need not be an isomorphism from the quotient onto the ambient algebra. This removes one demand from the old map-enrollment problem.

It does not remove the limit problem. An isomorphism committed between two quotient cones must still extend through later selected quotient levels. Arbitrary true subalgebras must receive such records, and the records must survive the actual recursion. A symmetry of the full forcing alone does not suffice: the forcing can contain a rigid complete subalgebra whose intermediate model defeats the intended conclusion.

Ordinary atomless probability algebras illustrate the local condition, since complete atomless subalgebras inherit their measure and are nowhere rigid. They do not by themselves provide the high distributivity and class-forcing preservation required for the present problem. The construction of a suitable downward-cofinal class F, compatible with set-forceability of V=HOD, remains open.

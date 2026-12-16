# Countably dense successors preserve the proved mixed quotient property

18 October 2026. Root mathematical derivation. No separate review yet.

Let B=RO(P_omega1*H_full), with the actual full-Hechler iteration.
If B forces Q to have a countable forcing-dense subset, then every
specified complete single-Cohen factor of RO(B*Q) has a Knaster
quotient. The forcing Q may depend on the entire B-extension and
may have both atoms and an atomless part.

This gives a successor closure consequence of the reviewed mixed
theorem without assuming that B has good sweet capture cores.
It does not cover a second full-Hechler successor or an arbitrary
Cohen-edge amalgam, whose added quotient need not be countably dense.

## Cone and lottery lemmas with the necessary hypotheses

Write K_C(A) for the assertion that every specified complete
single-Cohen subalgebra C of the complete ccc algebra A forces A/C
Knaster. This assertion can be vacuous. In particular, the next
cone lemma also requires a reference complete Cohen subalgebra.

Suppose A has K_C(A) and contains a complete Cohen algebra C_0.
Then every nonzero cone A|p has K_C(A|p).

To prove this, fix a specified complete Cohen E in A|p. If p=1
there is nothing to prove. Otherwise the complete image

    F={z meet not p:z in C_0}

is isomorphic to C_0|pi_(C_0)(not p), hence is a Cohen algebra
with unit not p. Choose complete isomorphisms i_E and i_F from
the standard Cohen algebra onto E and F. The diagonal map

    x |-> i_E(x) join i_F(x)

is a unital complete embedding into A. Its specified quotient is
Knaster by K_C(A). Every nonzero Cohen x meets p positively under
this embedding, so the projection of p is the top element of the
new Cohen factor. Restricting its quotient to p is exactly the
quotient (A|p)/E under the identification i_E. This cone is Knaster.

The reference factor cannot be dropped from this argument. Adding
an atomic summand to any algebra prevents a complete atomless
Cohen algebra from embedding unitally in the total algebra. The
bare universal assertion K_C is then vacuous even if another
summand has a bad Cohen quotient.

Next suppose A is a countable Boolean lottery of complete ccc
algebras A_n, each satisfying K_C. Then A satisfies K_C. Indeed,
for a specified C in A and the component unit v_n, its complete
image in A|v_n is C|pi_C(v_n), a nonzero Cohen cone whenever
v_n is nonzero. The component theorem gives a Knaster quotient
on that component below its Cohen projection. The surviving
countably many components cover the whole quotient.

A countable lottery of Knaster forcings is Knaster. Given an
uncountable family, restrict uncountably many members positively
to one fixed component and apply Knaster there. If a restriction
repeats uncountably often, those members are already linked.
Thus the conclusion also handles indexed repetitions and new
uncountable families in the Cohen extension.

## B absorbs one independent Cohen coordinate

The reviewed half-digit splitting of full ordinary Hechler forcing
gives, in every preterminal model N,

    H_b^N is equivalent to H_d^N times Cohen_e,
    d(n)=floor(b(n)/2), e(n)=b(n) mod 2.

On the dense even-bound presentation the exact map is

    (u,2F) |-> ((floor(u/2),F),u mod 2).

Its range is the dense product suborder with synchronized stem
lengths. For appended coordinates, b(n)>=2F(n) is equivalent
to floor(b(n)/2)>=F(n). Thus this is an actual full-forcing
equivalence, including arbitrary preterminal bounds.

Consequently B is isomorphic to B times Cohen, with the initial
P_omega1 algebra fixed. The mixed theorem therefore gives both
K_C(B) and K_C(B times Cohen). Both algebras have reference
Cohen factors. By the cone lemma, for every a>0 in B,

    K_C(B|a),
    K_C((B|a) times Cohen).                              (1)

The second algebra is the cone with unit (a,1) of B times Cohen.
No assertion that every cone individually absorbs Cohen is needed.

## An arbitrary named countably dense successor

Let A=RO(B*Q), where B forces that Q is countably forcing-dense.
Work with the completion of Q in the B-extension. It has at most
countably many atoms, and its atomless residual cone, if nonzero,
is a complete atomless algebra with a countable dense subset.
It is therefore isomorphic to the single-Cohen algebra.

Choose B-names enumerating all atoms, with zero entries as padding,
and a name for the residual cone. In A these give a countable
partition of 1 into Boolean values v_n and v_*, some possibly zero.
Put a_n=pi_B(v_n) and a_*=pi_B(v_*).

On each nonzero atomic component, the specified image B|a_n in
A|v_n has trivial relative quotient. Thus

    A|v_n is isomorphic to B|a_n.

On the nonzero residual component, the relative quotient over
the image B|a_* is countably dense and atomless. A name for a
Cohen isomorphism gives

    A|v_* is isomorphic to (B|a_*)*Cohen,
            hence to (B|a_*) times Cohen.

These statements use complete images in the cones, not the false
assumption that the v_n must belong to B. They remain valid when
the number of atoms and the existence of a residual part vary
with the B-generic filter.

Every nonzero component satisfies K_C by (1). The countable
lottery lemma proves

    every specified complete Cohen C in RO(B*Q)
    forces RO(B*Q)/C Knaster.                            (2)

The specified target C may mix all the original B information
and the new Q-generic. The proof does not restrict its embedding.

## Scope for the repair

The same proof applies to any ccc algebra B which contains a
reference Cohen factor and has K_C both for B and B times Cohen.
In particular, it applies to I*H_full whenever the reviewed
sweet-capture successor theorem has established K_C there,
since the same terminal half-digit splitting supplies absorption.
All statements can also be applied internally over a designated
parameter base when their hypotheses hold in that extension.

This permits arbitrary countably dense successor operations after
the proved mixed stage. It does not justify replacing the next
domination step by such an operation. A countably dense forcing
is an atomic/Cohen lottery and cannot add a function dominating
all functions of its ground model. Full Hechler forcing does add
such a function. Likewise an edge quotient in the equivariant
amalgamation construction need not be countably dense.

## Retained inputs

* `sweet_base_borel_reader_knaster_transfer.md`:
  `BCD45E4CCC602D9374F7C7CEE1367AEFAF4813671632B3B50D9498EF0DC64460`.
  The actual unrestricted mixed theorem and its general successor
  consequence.
* `terminal_cohen_core_coverage_obstruction.md`:
  `59D046D44C014AC78568E9293DDCEC4D539ACDF7317383F574D89F54B4F4450B`.
  The exact full-Hechler half-digit splitting, repeated above.

The cone and lottery lemmas and the named atomic/Cohen decomposition
are proved here. These conclusions have root review only at this
stage and do not complete the consistency repair.

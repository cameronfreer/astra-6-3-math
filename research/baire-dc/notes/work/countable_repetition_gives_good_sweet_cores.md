# Countable repetition gives good sweet cores

1 November 2026. Author derivation and checks only. No independent review
or formal verification. The full consistency repair remains open.

Canonical amalgams of arbitrarily many copies of one sweet forcing over
one fixed complete factor have local sweet capture with Knaster
remainders. In the shared-Hechler case this proves the Knaster quotient
property for every specified absolute single-Cohen factor of the entire
canonical amalgam. It does not decide the quotient of one vertex over
its old terminal Hechler factor.

## A fixed poset becomes centered after countably many generic copies

Work in a ZFC model N. Let P be a nonempty poset, with a weakest condition
adjoined if necessary. All products below have finite support. The
underlying set and order of P stay fixed in subsequent extensions.

**Lemma 1.** Forcing with P^omega makes this fixed P sigma-centered.

Write G_n for the upward-closed generic filter at coordinate n. For each
p in P the set

    D_p = {s in P^omega : some n<omega satisfies s(n) <= p}

is dense, with omitted coordinates interpreted as the weakest condition.
Given s, use an unused coordinate n and assign it p. Thus the
generic extension satisfies

    P = union_{n<omega} G_n.

Each G_n is centered: its finite subsets have a common stronger member
of G_n, which is still an element of the fixed P. This proves the lemma.
The argument itself requires no chain condition.

If every finite power of P is ccc in N, every finite-support power P^I
is ccc in N. For an uncountable family of finite conditions, first make
the supports a Delta-system. The restrictions to its finite root form
a family in a finite power of P. Two compatible root restrictions give
two compatible original conditions, since their remaining supports
are disjoint. Repeated root values cause no difficulty.

**Lemma 2.** Suppose every finite power of P is ccc. If J is an infinite
ground subset of I, then

    P^J forces P^(I\J) has precaliber omega_1.

In the P^J-extension, use any countably infinite subset of J in Lemma 1.
Write the resulting centered cover as P=union_n F_n. Given uncountably
many conditions of P^(I\J), form a Delta-system of supports and thin
until, at each coordinate of its finite root, all values lie in one
fixed F_n. This requires only countably many choices of a finite vector
of integers. Every finite subfamily has a common extension: use
centeredness at root coordinates and the original values elsewhere.
Thus the thinned family is centered.

The quotient by the J-coordinates really is this fixed remaining
product. The partition of coordinates gives a product decomposition,
and no new interpretation of the definition of P is used. Its Boolean
completion has the same precaliber conclusion by choosing dense
conditions below any proposed uncountable family of positive elements.

## Canonical powers of a sweet forcing over a complete factor

Work now in M. Let E be a complete Boolean algebra with a classically
sweet dense presentation, and let A be any specified complete subalgebra
of E. In the A-extension put Q=E/G_A, using a fixed quotient presentation.
For a nonempty ground set I define

    T_I = RO(A * product^{FS}_{i in I} Q_i),                 (1)

where all Q_i are specified copies of Q. Every vertex embedding of A
is the same specified embedding, transported through that copy of E.
Thus (1) is the canonical amalgam over A. If J is a subset of I, write
T_J for the canonical complete subalgebra given by those coordinates.
T_empty is A.

We use the classical amalgamation theorem of
[Roslanowski and Shelah, Sweet and sour, Theorem 4.1.5(1)](https://shelah.logic.at/files/95909/672.pdf),
printed p. 641. It gives a sweet presentation of the canonical amalgam
of two sweet forcings over an arbitrary common complete factor,
extending the given sweetness models. The extension relation in
Definition 4.1.4(1) keeps an old equivalence class inside its old dense
presentation. There is no sweetness hypothesis on the common factor.

**Theorem 3.** The algebras (1) have the following properties.

1. T_I is ccc. If I is nonempty and countable, it has a classically sweet
   dense presentation.
2. For every infinite J subset I, T_J forces T_I/G_(T_J) to have
   precaliber omega_1, and hence to be Knaster.
3. Every countable X subset T_I is contained in a complete sweet
   subalgebra S such that S forces T_I/G_S Knaster.
4. Every specified complete single-Cohen algebra C subset T_I forces
   T_I/G_C Knaster.

**Proof of 1.** A is ccc because it is a complete subalgebra of E. Each
nonempty finite canonical amalgam T_n is sweet by repeated applications
of the amalgamation theorem, starting with T_1=E. Consequently A forces
every finite power of Q to be ccc. The Delta-system argument above,
performed in the A-extension, proves ccc of every Q^I and hence of T_I.

For countably infinite I, enumerate its coordinates. At each finite
stage choose the sweet presentation of the next amalgam to extend the
previous sweetness model. The union of these presentations is dense in
T_I, since finite-support conditions use only finitely many coordinates.
It has countably many classes for each equivalence relation. An old
class never acquires new members. Therefore a sequence whose ith member
is E_i-equivalent to its limit lies in a stage containing that limit.
The sequence axiom holds in that stage. For the extension axiom take a
stage containing its two conditions; the relevant classes are unchanged
later. Directedness of a class is inherited from a stage containing it.
These facts verify all the classical sweetness axioms at the union.
The underlying embeddings into the finite-support limit are complete.

**Proof of 2.** First force with A. Apply Lemma 2 to the fixed Q and its
coordinate partition. The quotient after the J-coordinates is exactly
Q^(I\J). This proves the assertion in M after T_J, with the indicated
embeddings retained.

**Proof of 3.** If I is countable take S=T_I. Otherwise use ccc of T_I
to express each x in X as a join of a countable antichain of finite
normal forms. A normal form uses one A-condition and finitely many
conditions from the E-vertices. Such forms are dense: first decide a
finite support and the finitely many ground E-values in the quotient
names by strengthening the A-coordinate. Collect all vertex indices
used by these antichains in a countable J, and pad J to be infinite.
Every x belongs to T_J because T_J is complete in T_I and contains
all its chosen normal forms. Parts 1 and 2 give the desired S=T_J.

This is precisely L_cl(T_I), in the notation of
[Local sweet capture through Cohen amalgamation towers](local_sweet_capture_through_cohen_amalgamation.md),
SHA-256 `6DAC5E0331C8A726ACFB538EF9658E5E1F4BA912EF4C5A7F7D5E92D8B9BE2DB0`.

**Proof of 4.** Capture a countable dense subset of the specified C in
S as in part 3. Completeness then gives C subset S with its original
embedding. The completion of a sweet presentation is topologically
sweet, and its quotient by this specified Cohen algebra is
topologically sweet and sigma-linked, hence Knaster. These are the
completion and quotient inputs in
[Roslanowski and Shelah, How much sweetness is there in the universe?, Proposition 3.3 and Theorem 3.7](https://shelah.logic.at/files/95398/856.pdf).
Their application to complete algebras is checked in
[Audit of countable full-Hechler sweetness and Cohen quotients](audit_countable_hechler_sweetness.md),
SHA-256 `3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.

In the C-extension the factorization is

    T_I/G_C = (S/G_C) * (T_I/G_S).

The first forcing is Knaster and forces the second to be Knaster by
part 3. The two-step iteration is Knaster. This proves the claim for
the actual C embedding, without any assumption that C is Cohen over A.

## Application to the mixed Cohen and Hechler construction

Take

    E = RO(C_x * H_h^full),
    A = RO(H^M),

with A embedded using the same terminal real h. The existence and exact
meaning of that complete embedding are as in
[Ground evaluations for the old Hechler quotient](cohen_preextension_old_hechler_projection.md),
SHA-256 `779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB`.
Cohen forcing is sweet, and its full Hechler successor is sweet by
Proposition 4.1.6(1) of the cited Sweet and sour paper. Theorem 3 applies.

Thus the canonical shared-Hechler amalgam of any set of these vertices
has good countable sweet cores and has a Knaster quotient over every
specified absolute single-Cohen factor. The Cohen real defining that
factor may depend on several vertices and on h. Any infinite subfamily
of vertices gives a complete subalgebra with a precaliber omega_1
remainder; for a countable subfamily the subalgebra is also sweet.

In particular, this argument does not need a positive solution of the
Knaster question for Q=E/G_A in M[h]. It uses additional independent
Q-generics. There is no conflict with the nowhere sigma-centered result
for Q in M[h], or with its failure of precaliber omega_1 under ground CH,
proved in
[Centering obstructions for the old Hechler quotient](old_hechler_quotient_centering_obstructions.md),
SHA-256 `5184D51F4F0886D5311D31B4DD856CA7F5CC38C687C9338BEA96B59340156D46`.
The new centered cover exists only after the further product extension.

## Consequence for the repair and its remaining boundary

This gives another class of initial algebras satisfying L_cl. Section 2
of the retained local-capture theorem therefore permits arbitrary
canonical Cohen-amalgamation towers starting from T_I, when the
attachment vertices also satisfy L_cl. Those towers retain L_cl and
the Knaster quotient property for all absolute single-Cohen factors.
The advance is a closure theorem for the canonical construction.

It does not identify T_I with a common ambient forcing in which all
vertices share a full terminal Hechler real. Already for two vertices,
the natural map into (C_x0 times C_x1)*H_h^full is not regular, as proved in
[XOR in shared Hechler amalgams and the selector obstruction](xor_in_shared_hechler_amalgams.md),
SHA-256 `FB4B2CC03AF315102397CB718207490B3B4EC91420EC01B25B756BC86EE03D95`.
Transporting Theorem 3 through that map would be invalid.

The repair still needs control over relative Cohen endpoints above
parameter bases capturing omega_1-sequences, together with preservation
through the full Hechler operations that supply category covers. This
proof establishes neither L_cl(T_I*H_full) nor the requisite quotient
property over every such enlarged parameter base. Countable repetition
repairs fixed quotient remainders inside a canonical product; it does
not by itself supply the missing preservation theorem for the complete
consistency construction.

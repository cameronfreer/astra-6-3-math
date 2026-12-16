# A weaker amalgamation requirement and its Hechler boundary

17 October 2026. New investigation of the repair requirements. The results
below replace Knaster quotients by an exact finite-tree ccc condition for
one equivariant homogeneity operation. They also separate local sweetness,
which full Hechler preserves, from the required ccc of new amalgams.

There is a counterexample to the unrestricted preservation proposal:
local sweetness plus ccc of all finite Cohen-edge tree amalgams is not,
as stated, preserved by full Hechler. The counterexample uses a Suslin
tree and does not decide the pure-Hechler mixed-factor question.

## What the final argument asks for

The historical construction seeks a ccc final algebra B with parameter
bases capturing every name for an omega_1-sequence of ordinals, extensions
of all relative Cohen isomorphisms over the chosen bases, and a meager
cover of the full interpretations of all meager Borel sets coded over
each parameter model. The intended inner model is HOD of the class of
omega_1-sequences of ordinals. These are the requirements described in
[Judah and Shelah, Definition 2.3 and Theorems 2.4–2.5](https://shelah.logic.at/files/94693/446.pdf).
The article is retracted. This citation identifies the intended reduction;
it does not validate the construction in its Section 3.

The actual approximation construction uses parameter bases coded by at
most omega_1 ordinals. A repair should retain that explicit restriction.
The printed definition alone does not state a size restriction on its
existentially chosen base. Taking that base to be all of B makes its
relative-isomorphism clause vacuous. This observation is not an
identification of the author's stated retraction gap.

Knaster quotients and sweetness are not conclusions required of the final
inner model. They are sufficient tools used to construct the ccc algebra
and its automorphisms. Two observations separate their role from the final
choice and category steps.

First, in an ambient ZFC model, omega_1 many definitions using
omega_1-sequences of ordinal parameters can be coded by one such sequence.
Use a fixed definable bijection between omega_1 and its square. The codes
can include the formulas and their ordinal parameters. This is the reason
the intended HOD model is closed under ambient omega_1-sequences of its
members. Ambient dependent choices can then be brought into that inner
model. No Knaster argument is part of this coding step.

Second, all real codes already belong to that inner model. Once a set of
reals in it has a Baire-property witness in the ambient model, the open
set and meager Borel cover have real codes in the inner model. It has the
same reals, so those witnesses transfer. The forcing-theoretic work is to
obtain Baire-property witnesses for sets defined from the sequence
parameters, using the relative homogeneity and category cover.

For that purpose the cover must include the full Borel interpretations,
not just their points in the earlier model. The direct bounding lemma in
`persistent_countable_homogeneity_2026-10-17.md` shows that such a cover
bounds all earlier functions. Thus a replacement invariant cannot avoid
the genuine domination operation merely by weakening Knaster to ccc.

## Finite subtrees determine ccc of a canonical graph-tree amalgam

Let \(\mathcal T\) be a graph tree of any set size. Its vertices carry
complete Boolean algebras, and its edges carry specified complete
embeddings into their two endpoint algebras. Let \(D_F\) be the
canonical amalgam of a finite connected subtree F. Let D be the
canonical finite-support tree amalgam, completed from finite normal
forms. All embeddings and amalgams here are the specified canonical ones.

**Theorem 1.** D is ccc if and only if \(D_F\) is ccc for every
finite connected subtree F.

One implication follows from complete embeddings of finite subtrees.
For the converse, fix a root vertex. Refine every member of a proposed
uncountable antichain to a finite normal form and enlarge its finite
support to a connected subtree containing the root. Each path in a
graph tree is finite, so this keeps the support finite. If one support
occurs uncountably often, its finite subtree algebra already gives a
contradiction. Otherwise apply the Delta-system lemma to the supports.
Their pairwise intersection is one finite connected rooted subtree R.

We use the exact tree splitting identity

\[
D_{F\cup F'}\cong D_F*_{D_R}D_{F'}
\quad\text{if }F\cap F'=R.
\tag{1}
\]

To verify (1), attach the finitely many vertices outside R, one leaf at a
time. There is no edge joining \(F\setminus R\) to
\(F'\setminus R\), since such an edge would create a cycle. Each
attachment is the same unchanged-base canonical amalgam on both sides
of (1). Associativity of these attachments gives the identity, respecting
both original subtree embeddings. Equivalently, after forcing with
\(D_R\), the two collections of remaining branches are independent
factors. This is an identity for a canonical tree, not a consequence of
an arbitrary correct square.

Project each chosen normal form to \(D_R\). These projections are
positive. Since \(D_R\) is ccc, two of them are compatible. Equation
(1) makes the corresponding two original conditions compatible in the
amalgam of their supports and hence in D. This contradicts the proposed
antichain. The theorem follows.

The theorem concerns graph trees and finite normal forms. It does not
assert that an arbitrary uncountable increasing union of ccc forcings
is ccc.

### Consequence for one persistent homogeneity operation

Let a set group Gamma act on a ccc complete algebra B. Fix an isomorphism
between two specified complete subalgebras of B. Form the usual
\(\Gamma*\langle t\rangle\) coset tree, with vertex copies of B,
the prescribed twisting by Gamma, and the specified edge identifications.
If every finite connected amalgam of this diagram is ccc, Theorem 1
makes its whole amalgam ccc, even when Gamma is uncountable.

Left translation supplies the new group action. It extends the old
Gamma action on the root and makes t extend the prescribed isomorphism.
This uses no Knaster quotient assumption. The finite-tree ccc hypothesis
is exactly sufficient for this canonical construction.

The same assertion holds for relative Cohen edges over a fixed complete
parameter algebra A. Require that Gamma and the new map fix A, and share
the same A throughout the tree. Work in the A-extension, where the edges
are Cohen; or equivalently check ccc of the finite total amalgams.

This theorem removes Knaster from a single equivariant extension
operation. It does not show that the resulting algebra satisfies the
finite-tree hypothesis for arbitrary new edges which appear afterward.

## Local sweet capture survives a full Hechler step

Call a complete algebra B locally sweet if every countable subset of B
is contained in a complete subalgebra with a forcing-equivalent sweet
presentation. There is no requirement on the quotient above that core.

This property already implies ccc. If \(\{b_\xi:\xi<\omega_1\}\)
were an antichain, choose distinct binary sequences \(x_\xi\) and
form the countably many Boolean values

\[
a=\bigvee_{\xi<\omega_1}b_\xi,\qquad
a_n=\bigvee\{b_\xi:x_\xi(n)=1\}.
\]

The complete algebra generated by these values contains every
\(b_\xi\), by intersecting a with the corresponding binary sequence
of \(a_n\)'s and their complements. A sweet core containing those
generators would contain an uncountable antichain, a contradiction.

**Theorem 2.** If B is locally sweet, then
\(\operatorname{RO}(B*\mathbb H_{\mathrm{full}})\) is locally sweet.

Fix a countable family of target Boolean values in the full successor.
Both B and its full Hechler successor are ccc. Represent the targets by
countable antichains of normalized conditions \((p,s,\dot f)\).
For each bound name, choose countable deciding antichains for all of its
values. Collect the earlier conditions p and all Boolean coefficients in
these names. There are countably many coefficients. Put them inside one
complete sweet core \(S\lessdot B\).

The normalized conditions now belong to
\(S*\mathbb H^{V[G_S]}\). The old/full Hechler completeness lemma
gives its complete embedding into \(B*\mathbb H_{\mathrm{full}}\), with
the indicated bound names and terminal real unchanged. Since the target
antichains lie in the smaller algebra, their joins also lie there.
Composition with full Hechler over S is sweet. This supplies the required
core for every target family.

Thus the obstruction at a long Hechler successor is not the existence
of individual sweet cores. It concerns what the remainder does over
those cores and whether different copies can be amalgamated ccc.

### Local cores in an already ccc tree

Suppose the vertex algebras of a canonical graph tree are locally sweet,
its edge algebras are countably generated, and its full amalgam D is
ccc. Then D is locally sweet.

Represent a countable target family by countable antichains of finite
normal forms. Retain the countably many vertices used and the finite
paths between them. At each retained vertex choose a sweet core
containing the required normal-form components and the generators of
every incident retained edge. There are only countably many such
requirements. These cores have the same whole edge algebras as the
retained original tree.

The canonical core tree embeds completely into the retained vertex tree
by unchanged-base amalgamation and the correct finite-support direct
limit argument. It embeds completely into D because the retained tree
does. Choose extending sweetness models along its countably many
attachments. [Roslanowski and Shelah, Theorem 4.1.5(1)](https://shelah.logic.at/files/95909/672.pdf)
applies to arbitrary common complete bases, so it applies to these whole
edge algebras; the edges need not be Cohen. The extension relation in
Definition 4.1.4(1) makes each old equivalence class remain inside its
old stage. Thus the coherent countable union is sweet: a sweetness test
sequence equivalent to its limit lies in the stage containing that limit.
Its completion contains the target values. No Knaster tail is used in
this deduction.

The ccc assumption precedes the countable-antichain capture. This proof
must not be used circularly to establish ccc of the original amalgam.

## Full Hechler preserves amalgamation over old edges

**Theorem 3.** Let D be a ccc canonical finite-support graph-tree
amalgam of vertex algebras \(B_v\) over specified old edge algebras.
Replace each vertex by \(B_v*\mathbb H_v^{\mathrm{full}}\), leaving
every edge embedding inside the old \(B_v\) unchanged. Then the new
canonical tree amalgam \(D^+\) is ccc. More precisely,

\[
D^+\cong D*
  \prod_{v\in\mathcal T}^{\rm FS}
     \bigl(\mathbb H^{V[G_{B_v}]}\bigr)^{\rm fixed}.
\tag{2}
\]

Finite normal forms verify (2): first amalgamate the old vertex
conditions over the old edges; the new Hechler components have no edge
identifications, so they are independent over those old generics.
Extending across all finite subtrees proves the same identity for the
finite-support completion.

In the D-extension, every displayed Hechler poset keeps its fixed old
conditions and order. Its stem-centered cover remains centered: a finite
collection with one stem has the maximum of its bounds in the same
vertex model. Each factor is therefore still sigma-centered. Their
finite-support product is Knaster. Hence D forces the quotient in (2)
Knaster, and \(D^+\) is ccc.

This theorem applies to arbitrary complete old edge algebras, including
relative Cohen edges. It proves that already verified homogeneity tasks
can coexist with later domination steps. It does not apply to an edge
whose name mixes an earlier vertex with its newly added Hechler real.

Independently of amalgamation, every old automorphism of B extends to
\(B*\mathbb H_{\mathrm{full}}\) by transporting bound names and keeping
the terminal stem unchanged. It fixes the terminal generic real, and
these extensions respect group composition. This persistence needs only
the ordinary full-Hechler construction.

## The literal weaker invariant fails after full Hechler

Here is an explicit relative-consistency obstruction to the proposed
general preservation assertion. Assume T is a normal splitting Suslin
tree of height omega_1, with countable levels. Put
\(B=\operatorname{RO}(T)\).

B is locally sweet. For a countable set of Boolean values, choose their
countable maximal antichain representations in T. A countable level
above all nodes used in those representations refines every one of
these values. The complete subalgebra generated by that level is atomic
with countably many atoms, hence has a countable dense sweet
presentation, and contains the specified countable set.

T adds no reals. Given a name for a real, the deciding antichains for
all its coordinates lie below one countable level. Every node at that
level decides the entire name as a ground real. In particular, B has no
complete Cohen subalgebra. Therefore every finite canonical tree of
copies of B with complete Cohen edge algebras is ccc in the literal
sense: no nontrivial such tree exists, and the one-vertex tree is ccc.

Since T adds no functions in omega^omega,

\[
B*\mathbb H_{\mathrm{full}}\cong
\operatorname{RO}(T\times\mathbb H^V).
\tag{3}
\]

Let C be a complete Cohen factor of the Hechler coordinate, for example
the standard parity factor. By Theorem 2, (3) remains locally sweet.
But the two-copy amalgam over this C is nonccc. In the C-extension it
has the product representation

\[
\bigl(T\times(\mathbb H/C)\bigr)
\times
\bigl(T\times(\mathbb H/C)\bigr),
\tag{4}
\]

which contains \(T\times T\) with its original incompatibility.
For every node t choose two different immediate successors
\(t^0,t^1\). The family

\[
\{(t^0,t^1):t\in T\}
\tag{5}
\]

is an uncountable antichain in \(T\times T\). If two parent nodes
are incomparable, their successor pairs are incompatible. If one parent
extends the other, both successors of the later parent lie on at most
one of the earlier parent's two chosen branches; the other product
coordinate is incompatible. Cohen forcing preserves omega_1, so (5)
remains uncountable after C. Equations (3)–(4) prove the failure.

This counterexample refutes closure under full Hechler of the conjunction

\[
\text{local sweetness}
\quad+\quad
\text{ccc of every finite Cohen-edge tree amalgam}.
\]

It uses the absence of Cohen factors before the Hechler step. It does
not refute a strengthened proposal also requiring all old finite
products ccc, nor one retaining total Knasterness. In particular it is
not a counterexample for \(P_{\omega_1+1}\).

## Coherent local models still need correct limit embeddings

Local sweet capture does not supply a coherent system of cores, and
ccc of finite amalgams does not supply regularity of a proposed limit
map. The existing terminal-envelope example remains decisive even
after Knaster is removed from the desired conclusion.

Inside \(P_\omega*\mathbb H_b^{\mathrm{full}}\), let E_n keep the first
n preterminal coordinates and the common terminal b. Each E_n is sweet
and complete in the full algebra. However the direct union of the E_n
is not a regular suborder of the full algebra. For
\(g(n)=d_n(0)\), its direct-limit forcing makes
\(g\not\leq^*b\), by deciding b(n) before assigning the fresh
\(d_n(0)\). The full terminal forcing makes \(g\leq^*b\).

Consequently a local-model repair still needs the correct-square or
explicit reduction hypotheses that make its countable unions regular
in the intended ambient forcing. Existing complete embeddings at each
stage do not imply that conclusion. The countable replay in the verified
persistence note has the required canonical construction data; an
arbitrary collection of local sweet cores does not.

## The resulting weaker construction target

For a specified relative homogeneity task over A, it is sufficient to
prove ccc for every finite subtree in its actual equivariant diagram.
Theorem 1 then handles the entire group action, without a Knaster
quotient. Theorem 2 retains individual sweet cores through full
Hechler. Theorem 3 retains the finite-tree ccc conclusions for every
edge already present before that Hechler step.

The remaining requirement is therefore narrower than universal Knaster:
after a full domination step, prove finite-tree ccc for the new relative
Cohen edges over the selected parameter bases, and retain a correct
coherent approximation system at the required limits. The Suslin-tree
example proves that local sweetness alone cannot discharge this new-edge
requirement. The terminal-envelope example proves that stagewise local
models alone cannot discharge the limit requirement.

Neither obstruction proves that the intended repair is impossible.
They do show why weakening the chain condition changes the precise
task but does not automatically complete the construction. The new
finite-tree theorem is a usable replacement for Knaster in each
verified homogeneity operation; preservation for the pure-Hechler mixed
edges remains an independent mathematical statement.

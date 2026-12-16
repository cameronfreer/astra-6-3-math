# Independent audit of the analytic lifting argument

This audit concerns [AL](u4-analytic-lift-dec14.md) relative to
[AB](u4-analytic-base-dec14.md). It records the checks needed to
distinguish an actual one-projection proof from one requiring a
sequence of witness choices.

**Assessment.** The single-projection and separation arguments
pass these checks. The larger structural statement requires an
additional construction. Its details are in
[the tuple note](u4-structural-dec14.md).

## The value field

The $Z_\eta$ in both notes range over exactly the sets ordinal
definable without individual real parameters in the initial
$L(R)$. The first part of a second-sort marker is the real
itself, and the remaining part is the entire vector
$\eta\mapsto 1_{Z_\eta}(r)$. No bit for a real parameter is
required separately in this enumeration. Varying the real
parameter in the ground definition gives a single ordinal
function of the relation index. The actual parameter is encoded
by joining it with the input real. This uses the same $r$ for all
ordinal indices and all bit tests. In particular (1) of AL can
be implemented with *one extra* marker regardless of the height
of the output ordinal.

The backward reduction through the two preparations acts on one
relation at a time. It first includes all indices of conditions
of the last preparation, then all indices for the first. Both
actual filters and both indexing tables belong to the inner
model by evaluation from the two preparation generics. The
union over conditions used to read a forcing name therefore
uses a wellorderable set of conditions. No union over the
unwellordered real parameters of the collapse occurs.

## Visibility of the forcing table

The condition index in AL (2) includes the entire restricted
tree requirement before selection. Its high part and low part
have ground wellorderings in the prepared model. Only the
finitely many collapse entries at the displayed positions are
left out. In AB.3 the collapse condition on the support has
exactly this domain, and its missing values are precisely the
displayed real fields. Repeated real fields are allowed at
distinct collapse positions. It is the primary orbits, not
the real fields, that have to be distinct.

Every formula in (2) is evaluated by satisfaction with its
syntax coded as set data. The fixed target $Y$ enters through
its description on common support, so it is unnecessary for
$Y$ itself to belong to the forcing ground. Taking a bound
on the first working ordinal shapes by Replacement does not
select witnesses for these shapes. Using all shapes below
that ordinal bound in the ground suffices.

For the reverse direction of the forcing test, it matters
that the final list of corrections is formed from full lists
of ordinal indices *before* restricting to visible labels.
An operation that first chooses the labels via the low generic
might fail to be a ground list. The AB proof instead takes the
differences across all labels. They vanish on the visible
positions at the actual arguments. The high list is a ground
list by primary closure and secondary distributivity. Thus
the supports and the name used in AL match the prerequisites
of the AB forcing test.

For (3) and (4) of AL the visible requirements and the ground
answer predicates are jointly Boolean in the inputs, including
the supplied marker. Negative bit answers are complements of
these predicates **on a supplied witness**. No complement of
a projection is taken at this step. The extra marker imposes
no independence condition on the tuple, since it occurs only
in the Boolean syntax, never as an additional argument of a
formula in (2).

## The final separation

The ordinal-set name for the code can be built from the literal
product conditions on the indicated finite support. For a
positive bit take a dense condition forcing the bit and the
defining clause of the code. The restriction argument of AB.3
preserves that forcing assertion. Conversely the supported
conditions in the generic are truthful. This proves that the
restricted name evaluates to the given ordinal code in the
actual generic. The name is fixed under any transformation
of an unused low column alone.

For each fixed ordinal tail and every other column the generic
meets the dense sets forcing unbounded disagreement with that
tail flip of the chosen column. Thus the positive evaluation at
the column and all its negative evaluations at tails hold
simultaneously. Each tail flip of the column is in the inner
model. A rank function on the expression in the inner model
gives absoluteness of evaluation in the outer model. One
condition then forces the universal statement over all these
tails. Its own low-column domain is bounded since it is a
condition of the original HOD forcing, even if the outer
collapse affects the cardinal properties of $\theta$. Flipping
beyond that bound is an automorphism of the literal low order
and leaves all the other factors unchanged. This is enough for
the contradiction. Its action on the two aggregates plays no
role here.

## Scope

Passing to $L(R)$ alone proves the projective conservativity
stated in AL. To retain a designated set of reals $A$ start
instead with $L(U,A)$ as in the tuple note, with
$U=V_{\omega+1}$ and a recursive coding of $A$ into a predicate
on finite tuples. The auxiliary choice ground then uses the two
fixed parameters. One must recover the predicate from the
high labels before appealing to the ground inside the model
constructed over the power set. This is why the tuple note
checks the hereditary size of the tables needed in that
decoding. For a counterexample to $\forall A\,\exists B\,
\varphi(A,B)$ with projective matrix, failure for the given
$A$ descends to the smaller ground, and the exact preservation
of its sets of reals lifts that same failure to the new model.
This proves the $\Pi^2_2$ assertion. The fixed-rank statement
$\mathsf U_4$ itself cannot be structurally conservative. For
arbitrary protected ranks the new carrier for the amorphous
set varies, as explained in §6 of the tuple note.

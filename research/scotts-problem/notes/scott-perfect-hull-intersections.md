# Exact intersections of the elementary hulls

Use the internal finite tables and overspill proof in scott-perfect-factor-fusion.md, with countable nonstandard old PA model N and SSy(N)=B. The tables can additionally enforce

    N_I ∩ N_J = N_(I∩J)       for all subfamilies I,J of the final perfect set.

Here N_I is the actual Skolem hull of the old N and the indicated branch generators in one common elementary extension. The base in this equality is N itself.

At a protected splitting front fix two terms t(w,u), s(w,v) with old parameters. The variables w are the common support, and u and v are the two disjoint private supports, all assigned to distinct front cones; a variable repeated within a term is handled by substitution. In N sample independent input labels from the prescribed cones of its current internal table, and write W,U,V for the corresponding vertex values. Their ranges and sampling multiplicities are internally finite.

Define m(w) using old parameters to be the least most-frequent value of t(w,U) under this private sampling; for an empty private list it is simply t(w). It is an arithmetic Skolem function of the shared **vertex values**, since its computation sums over the old private table and cones. For each fixed w, any value other than m(w) has probability at most one half, ties included. Independence of the private lists gives

    Pr[t(W,U)=s(W,V) and t(W,U)≠m(W)] ≤ 1/2.

Indeed, first fix W and V and sum over U. Thus one of the disjoint events t≠s and t=s=m(W) has internal conditional probability at least 1/4 on this front. Use that event as the initial positive joint residual of the grid refinement. Duplicate all leaves, preserve the event on every transversal, and reset the internal table by overspill as in the original construction. This works for an internal formula involving the old function m just as for a single bit test: at each standard depth a simultaneous array exists by positive counting, and the requirement through depth k is one arithmetic formula. Other cones are sampled independently. Subsequent table restrictions preserve the alternative on the designated cones. Add it to the compactness diagram for all final branch tuples in those cones.

Schedule all pairs, orders, and shared-variable patterns at arbitrarily late finite fronts, one finite refinement at a time. If two actual presentations by t and s give the same element, they fall under the equality alternative once the branches of both terms are separated. Their value then equals m evaluated on the shared generators, proving the equality of hulls. The construction needs no internally coded sequence of all terms and no extra set of permanently shared branches.

One can simultaneously preserve coinitiality above the standard cut. For each term on a tuple of distinct cones, sample from the current internal table. If some standard value n has positive standard-part probability, use the corresponding equality event for a refinement. Otherwise t>k has standard-part probability one for each standard k. Overspill gives one old nonstandard h for which t>h still has internal probability at least one half. Use this event instead. Process the patterns successively so each starts with a fresh internal table and a positive standard lower bound. Hence every nonstandard element of the common hull exceeds some nonstandard integer of N. The original cofinality argument still applies.

Together these two properties also prove exact intersections of standard systems. If a∈N_I and a'∈N_J code the same real, either they are equal or the least bit position at which they differ is nonstandard. In the latter case choose an old nonstandard h below it by coinitiality. Their remainders modulo 2^h are literally equal and still code the real. By the model intersection this common code lies in N_(I∩J). This proof uses countability of N in scheduling its old-parameter terms; it makes no claim for arbitrary N with the same standard system.

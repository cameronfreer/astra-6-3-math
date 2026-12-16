# The exit-parity singleton does not itself trap an old Cohen endpoint

Keep the models, bounded head P, full recomputed head H_W, sequence r_i converging to r_infty, initial condition p_*, and exit-parity P-name y from `arbitrary_terminal_sides_2026-11-12.md`. In particular P below p_* forces y to be Cohen over W. The old source is the two-step iteration H^M followed by full UM in its head extension. Fix any specified old Cohen endpoint c in that source.

For every p below p_*, every terminal freezing height n, and every W-closed nowhere-dense F, the condition

    q = (p, n, {y})

in P followed by full UM has an extension forcing c outside F. Thus this singleton condition cannot itself witness loss of Cohen genericity. The statement applies for every strengthening of the head p, while retaining this singleton form of the terminal side. It makes no assertion that these conditions are dense among arbitrary terminal side names.

## The full-head input

Section "A specified Cohen factor under recomputation" of `correlated_terminal_blocks.md` proves that the old stem rows for c still give a complete Cohen embedding in H_W followed by full UM. It applies here with the countable iteration length equal to two. Consequently any full-head terminal condition meets some old c-row whose output cylinder is disjoint from F. This is the precise previously established preservation result used below.

## Joint finite realization

The following is a strengthened formulation of the argument in the exit-parity note. Given p below p_*, there are a bounded p_0 below p, a full-head condition h below p_0, a natural I, and a word s of length I with these properties.

1. Both p_0 and h fix the first I exit parities to s.
2. The side of h contains R={r_infty} union {r_i:i at least I}.
3. If h' is a full-head extension of h and a is an old head condition compatible with h', then for every finite v extending s there is a bounded extension b of p_0 and a which forces v to be a prefix of y.

For construction, choose I so every tail r_i lies in the frozen front of p. Add the compact R to p's side in H_W. The finitely many earlier r_i are outside that side, so increase its height until their first exits are fixed. Realize this finite front by a bounded p_0 extending p, using finitely many old eventually-zero branch witnesses. Let h have this front and the union of p_0's side with R. This gives the first two properties.

For the third, take a full common extension of h' and a. At the maximum of the frozen heights of p_0 and a, its front contains the corresponding prefixes of every point of R. Choose a bounded common extension of p_0 and a with that front. This is possible because their sides lie in some K_j and any extra front nodes can be witnessed by finitely many old branches. Each r_i is outside its bounded side, while every tail r_i is still present on its frozen front. The exit-parity finite-freedom lemma can therefore prescribe the remaining finitely many bits of v. All earlier bits remain s.

In particular, suppose h' decides finitely many bits of finitely many old head names. Choose one member a of their old joint deciding row compatible with h'. Applying the third property preserves all these decisions while prescribing any desired finite y-word extending s. This includes decisions of an old terminal side's finite tree front.

## Applying the realization to the singleton

Take I at least n in the joint-realization construction. Then p_0 decides y through length n by the word s. Any singleton front previously decided by p is retained because p_0 strengthens p.

Choose any y_0 in W extending s. Consider (h,n,{y_0}) in H_W followed by full UM. By the full-head input it is compatible with an old c-row b=(a,m,S_b) for an output cylinder disjoint from F. Choose a full compatibility witness. Refine its head to h' so the relevant front of the old head-name S_b is decided through height max(n,m). Refine a jointly with its old deciding row to an old head condition a' compatible with h' and forcing those finite decisions.

Choose v extending s and y_0 through at least max(n,m). Joint finite realization supplies a bounded head condition below p_0 and a' forcing y to extend v. Thus {y} and S_b have exactly the same fronts through max(n,m) as {y_0} and S_b in the full compatibility witness. Their union is a compact nowhere-dense body and respects both frozen fronts. With freezing height max(n,m), this union gives a terminal common extension of q and the old c-row b. It forces the indicated c-prefix disjoint from F, as required.

This argument uses the actual source rows and their actual interpretation under P. It does not replace the original endpoint or change the terminal tree used by its name.

## Borel side readings from y

The same proof handles q=(p,n,K(y)) when K is a W-Borel reading of a nonempty compact nowhere-dense set and its domain of validity is comeager for the Cohen support of y below p. Restrict to a comeager G_delta D on which K is continuous as a compact-valued map and has the stated properties. In the construction choose y_0 in D extending s. Continuity gives a sufficiently long v extending y_0 such that every point of D extending v has the same relevant finite K-front as K(y_0). Joint finite realization supplies the required bounded head condition. P forces y in D, so its actual side has the desired front.

If validity of K(y) was initially known only as a P-forced Borel property below p, one can use p_0 and s from joint realization. The Cohen support of y below p_0 is all of [s]. A nonmeager Borel set of invalid inputs in [s] would be comeager in some subcylinder. P can realize that subcylinder and forces y Cohen over W, which contradicts the original forced validity. Thus validity is comeager in [s], and the preceding continuous-reading argument applies there.

One can also add an old head-name A for a compact nowhere-dense side, using K(y) union A as the terminal body. In the full comparison use K(y_0) union A. Include the finitely many A-front decisions in the old joint deciding row together with those for S_b. The same finite-front union then provides a common terminal extension. A must have a valid old interpretation in both head forcings, for example an old full-head UM side name with a valid default outside its original condition.

Arbitrary further terminal enlargements may use new P-names that are not covered by these forms. Existence of the escaping extension just proved does not establish preservation of c under all such enlargements, and it does not prove Knasterness of the arbitrary mixed quotient.

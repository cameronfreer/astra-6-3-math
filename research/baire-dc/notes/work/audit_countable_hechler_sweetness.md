# Audit of countable full-Hechler sweetness and Cohen quotients

18 October 2026. Independent foundational audit.

**Verdict:** the local input needed by the project is sound. For every
countable ordinal delta, the full finite-support Hechler iteration
P_delta*H has a topologically sweet dense presentation. Every specified
complete single-Cohen subalgebra of its completion therefore forces its
quotient sigma-linked. No CH assumption, restriction on bound names, or
special form of the Cohen embedding is required.

This audit verifies topological sweetness, which is sufficient for that
conclusion. It does not silently substitute topological sweetness in any
separate assertion whose hypothesis specifically requires an original
Shelah sweetness model.

## Primary source anchors

Roslanowski and Shelah, *Sweet & sour and other flavours of ccc forcing
notions*, Archive for Mathematical Logic 43 (2004), 583--663:
https://shelah.logic.at/files/95909/672.pdf .

- Definition 4.1.4(2), printed p. 641: extension of topological sweetness
  models requires a complete forcing inclusion, openness of the old
  forcing, and unchanged induced topology.
- Proposition 4.2.2, pp. 642--643: an original sweet presentation on the
  whole forcing with binary least upper bounds supplies iterable sweetness.
- Theorem 4.2.4, pp. 643--647: a topologically sweet P and P-names forced
  to form an iterably sweet forcing have a dense two-step presentation
  extending the old model. The end of the proof explicitly verifies the
  old forcing is open and its topology unchanged.

Roslanowski and Shelah, *How much sweetness is there in the universe?*,
Mathematical Logic Quarterly 52 (2006), 71--86:
https://shelah.logic.at/files/95398/856.pdf .

- Proposition 3.3, pp. 80--81, transfers topological sweetness from a dense
  subforcing to a forcing with the stated GLB property, in particular a
  Boolean completion.
- Theorem 3.7, pp. 82--83, applies to a countable atomless Cohen poset
  completely included in the chosen topologically sweet presentation.
- Lemma 0.3(2), p. 72, supplies locally linked neighborhoods.

These sources are the published 2004 and 2006 papers. This route does not
use the retracted Judah--Shelah consistency argument.

## Full Hechler forcing meets the iterand hypothesis

Here use stronger-is-larger order, matching the sources. Take the
normalized Hechler presentation

    H={(s,f): s in omega^{<omega}, f in omega^omega, s subset f},
    (s,f) <= (t,g) iff s subset t and f <= g pointwise.

This is the usual ordinary Hechler forcing. If a presentation permits
irrelevant bound values below an already fixed stem, normalizing those
values gives the same separative forcing; it need not be a literal dense
subset under a convention that compares irrelevant values.

Define

    (s,f) E_n (t,g)
      iff s=t and f restricted to (|s|+n)
                     equals g restricted to (|s|+n).

There are countably many E_n classes. Each is directed by pointwise
maximum of its bounds. For a sequence p_i E_i p_omega, and a fixed n,
take the pointwise maximum of the bounds of p_omega and all p_i with
i>=n, retaining their common stem. This maximum is finite at every
coordinate: all sufficiently late bounds agree there with the limit
bound. It agrees with the limit through |s|+n. This proves the sequence
axiom.

For the extension axiom, suppose (s,f)<=(t,g). Given n, choose k with
|s|+k>=|t|+n. For any (s,f') E_k (s,f), the condition

    (t,max(g,f'))

extends (s,f') and is E_n-equivalent to (t,g). Normalization holds because
f'=f<=g below |t|, where g=t. Thus all original sweetness axioms hold
on the whole normalized H.

Compatible conditions have comparable stems, and their least common
strengthening uses the longer stem and the pointwise maximum of the
bounds. Compatibility ensures that maximum agrees with the longer stem.
The iterable-sweetness hypothesis follows.

This construction is a ZFC argument internal to each intermediate
extension. Its f ranges over *all* functions of that extension. Therefore
it verifies the name for full Hechler forcing, not an old restricted copy.
The definitions supply the basis name uniformly; arbitrary predecessor
names in the iteration require no additional reading or continuity
assumption.

## Coherent presentations through arbitrary countable ordinals

Start with a topologically sweet presentation of one Hechler step. It can
be obtained directly from the displayed sweetness relations by their
class topology, isolating the weakest condition. The classical extension
and sequence axioms give the required topological convergence property.
The zero-step case is trivial.

Inductively suppose R_alpha is a dense presentation of the actual
P_alpha. Transport the full-Hechler name across this dense equivalence
and apply the cited two-step theorem. Its resulting R_{alpha+1} is dense
in R_alpha*H and presents the actual P_{alpha+1}. The equivalence retains
the old coordinates and their canonical generic objects. Identify
R_alpha with the old open subforcing in R_{alpha+1}.

The theorem is applied after the nontrivial first step; no reliance is
placed on its displayed proof's dense-set formula when the first forcing
has only its weakest condition.

At a countable limit lambda use

    R_lambda = union_{alpha<lambda} R_alpha.

This is dense in the actual finite-support limit: a condition has bounded
finite support, hence belongs to an earlier P_alpha, where it has an
R_alpha refinement. Each R_alpha is complete in the limit because it is
dense in P_alpha and P_alpha is a complete initial subforcing of the
finite-support iteration.

Give R_lambda the topology with basis the union of the earlier bases.
There are countably many basis members. Coherence implies each old stage
is open and has exactly its earlier topology: every later basis member
restricts to an open set of that earlier topology.

To check sweetness, let r_n converge to r, let q strengthen r, and choose
a neighborhood W of q. Take a stage containing r and q and a basis
neighborhood of q inside W; enlarge the stage if necessary. Because this
stage is open, r_n eventually lies in it. Its topology is unchanged, so
the tail still converges to r there. Sweetness in that stage supplies the
required stronger condition in W above infinitely many r_n.

This proves the limit step. Transfinite induction covers every ordinal
less than omega1, not just finite iterations or an omega sequence. Adding
the terminal full Hechler step is one more successor and remains within
that range.

The argument does not apply to countable-support iteration limits, where
finite-support density fails, or to an omega1 union, where the proposed
basis need not be countable. It also does not replace the full terminal
forcing at a limit by a union of earlier terminal envelopes.

## Completion and the arbitrary specified Cohen embedding

For clarity, possible syntactic repetitions of names do not obstruct
completion transfer. If i:R->B^+ is the canonical dense Boolean map, use
basis sets

    W(U_1,...,U_k)
      ={b: for each j some r_j in U_j has i(r_j)<=b},

where the inequality is now Boolean order, and isolate 1. Given a
convergent Boolean sequence and finitely many witnesses r_j below its
target strengthening, choose shrinking neighborhoods of those witnesses.
Lift a subsequence into each neighborhood. Repeated sweetness gives
stronger witnesses r_j^* dominating a common infinite subsequence.
The Boolean join of their images is below the target strengthening and
below that subsequence, and belongs to the requested W. Thus B^+ is
topologically sweet even if i was not injective on syntactic conditions.

Now let C be the specified complete Cohen subalgebra of B. Its countable
dense Cohen poset K is literally a complete subforcing of B^+. Apply the
quoted Cohen-quotient theorem there. This matches its hypothesis without
requiring K to have been contained in the initially chosen R. The
quotient has a countable base of locally linked neighborhoods, hence a
countable linked cover. Passing to its Boolean completion preserves that
cover by taking upward closures.

## Audit conclusion

The claimed local sigma-linked quotient theorem passes this audit.
The necessary countable-limit coherence is supplied by the stronger
two-step theorem's open-extension conclusion, and the arbitrary Cohen
embedding is handled in the Boolean completion. Neither step requires
identifying an old Boolean completion with all of its new joins in a
forcing extension.

For future citations, the bare assertion that a successor of a sweet
forcing is sweet is less informative than the extending-presentation
theorem: the latter is what makes the countable-limit proof explicit.

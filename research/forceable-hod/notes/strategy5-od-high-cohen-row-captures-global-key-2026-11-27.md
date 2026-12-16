# An OD high Cohen row captures a small global HOD key

Date: 27 November 2026. Strategy 5. Elementary obstruction to one proposed class-coding repair.

## 1. The local capture lemma

Let M be an inner model of an outer universe V. Let p be a subset of an ordinal theta in M. Let kappa be a regular cardinal of M with theta<kappa, and let h subseteq kappa be Add(kappa,1)^M-generic over M. Here the forcing consists of ALL M partial binary functions of M-size below kappa, not a smaller frozen presentation computed in an earlier ground.

Then p belongs to L[h]. In fact there is an ordinal beta<kappa such that

    p = {xi<theta : h(beta+xi)=1}.

Proof. Work in M. Given a condition s, its domain is bounded in kappa. Choose beta above that domain with beta+theta<kappa, and extend s by placing the characteristic function of p on the interval [beta,beta+theta). This is a legal M-condition. Thus conditions with such a block form an M-dense set, which h meets. The displayed formula recovers p from h and ordinal parameters in V. No uniform choice of beta is needed for ordinal definability.

## 2. Obstruction to a nonself model with a global set key

Suppose additionally that V=HOD(p), and that h is OD in V. The local lemma then makes p OD in V. Substitution of that ordinal definition into definitions using p gives V=HOD.

Consequently a NONSELF model V=HOD(p), with p subseteq theta, cannot have an OD high Cohen row of this kind over any inner model M containing p, once its height exceeds theta.

The conclusion only needs h to be OD in the final universe. It does not require M to be a ground, or h to be the only generic added later.

## 3. Relevance to the moving-defect proposal

Consider the recipe: start with a small non-OD key p; use current-model high Cohen forcings to build class-many columns; self-encode every sufficiently high row so those rows become individually OD; hope p remains the sole set-sized defect.

This recipe fails already at the first sufficiently high self-encoded Cohen row. That row has coded p into some bounded block by genericity. Making the row OD therefore makes p OD as well. If the global HOD(p) requirement was achieved, the whole universe is self-HOD.

This is distinct from the independent mixed-column obstruction. In the independent case, unbounded finite tops leave class-many movable defects, while an eventual self-encoding tail supplies a self-HOD ground. In the present case, genuine current-model dependence on the old key destroys its intended non-OD status once a high row is made OD.

## 4. Why frozen presentations escape this lemma, but do not finish the construction

If the high forcing is Add(kappa,1)^L and p is not in L, the dense set used in Section 1 need not belong to L and its block extensions may not be legal old conditions. The capture lemma therefore does not apply. This is exactly the old-versus-current presentation distinction; it must not be suppressed.

Nor can one freely XOR a new real into an old high condition. Even choosing, in each coordinate, one old bit-flip automorphism based on a key does not ensure that the resulting infinite array is an old full-product condition. An asserted product isomorphism needs an explicit old-array or transported-order argument.

A safe masking example starts from a genuine product E[r], where E is the self-encoding class extension and r is a separately added real, and defines displayed rows by bounded flips of E's rows chosen from r. That example still has E as a self-HOD set ground. It is not a theorem about an arbitrary current-model class product after adjoining r.

## 5. Exact remaining possibility

The lemma does not exclude high OD objects added by specially restricted forcings whose generics cannot absorb the old key in this way. A viable moving-defect construction would have to specify such a presentation, retain the global HOD(p) property, and arrange that removing a set-sized ground quotient exposes a new defect without leaving a self-HOD ground. No such construction is supplied here.

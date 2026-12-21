import Classes

/-! Chains satisfying all the clauses, and the bound obtained from the
six-vertex clause. -/

open Classical

namespace Samples

/-- Six rows of `Y` restrict on `K` to the edges of a six-cycle on columns
avoided by every other row. On some of the columns the other rows are distinct
and form a chain. For finite samples this gives exactly the relation space of
clause (b), by `Cycle.relations`. -/
def Certificate {U : Type u} (E : U → U → Prop) (K Y : U → Prop) : Prop :=
  ∃ z y : Fin 6 → U, (∀ i j, z i = z j → i = j) ∧ (∀ i, K (z i)) ∧ (∀ i, Y (y i)) ∧
    (∀ i k, K k → (E (y i) k ↔ k = z i ∨ k = z (i+1))) ∧
    (∀ t, Y t → (∃ i, t = y i) ∨ ∀ i, ¬E t (z i)) ∧
    ∃ L : U → Prop, (∀ k, L k → K k) ∧ ∀ t t', Y t → Y t' → (∀ i, ¬E t (z i)) →
      (∀ i, ¬E t' (z i)) → t ≠ t' → (∃ k, L k ∧ ¬(E t k ↔ E t' k)) ∧
        ((∀ k, L k → E t k → E t' k) ∨ ∀ k, L k → E t' k → E t k)

/-- A chain with all the clauses. The projection in `six` uses the sample `s`
stages after the one carrying the face. -/
structure SetChain (U : Type u) (s : Nat) extends Chain U where
  /-- A limit label, given by the first upper label of a list with two halves. -/
  limit : ∃ w z, lt z w ∧ ∀ x, lt x w → ∃ y, lt x y ∧ lt y w
  top : ∀ i, ∃ c, D i c ∧ ∀ x, D i x → ¬lt c x
  late : ∀ {i A a}, D i a → (at_ (i+2)).V (i+2) A →
    (∀ x, (at_ (i+2)).Face (i+2) A a x → ∃ c, D i c ∧ ¬lt c x) →
    ∃ t, D (i+1) t ∧ (∀ c, D i c → lt c t) ∧
      ∀ x, D (i+2) x → (E t x ↔ (at_ (i+2)).Face (i+2) A a x)
  empty : ∀ i, ∃ t, D (i+1) t ∧ (∀ c, D i c → lt c t) ∧ ∀ x, D (i+2) x → ¬E t x
  six : ∀ {i A c}, D i c → (∀ x, D i x → ¬lt c x) → (at_ (i+2)).V (i+2) A →
    (∀ x, (at_ (i+2)).Face (i+2) A c x → lt c x) →
    Certificate E (fun k => D (i+2+s) k ∧ ¬lt c k)
      (fun t => D (i+1) t ∧ (at_ (i+2)).Face (i+2) A c t) →
    ∀ x, (at_ (i+2)).Face (i+2) A c x → ∃ g, D (i+1) g ∧ ¬lt g x

namespace SetChain
open Chain
variable {U : Type u} {s : Nat} {C : SetChain U s}

/-- A nonempty trace of an available section is a face. -/
theorem face {R : U → U → Prop} {j a : _} (n : Nat) (ne : ∃ x, C.D j x ∧ R x a) (x : U) :
    (C.at_ n).Face j (fun x y => bit (R x y)) a x ↔ C.D j x ∧ R x a := by
  obtain ⟨m, hm, am⟩ := ne
  unfold Tables.Face
  rw [C.D_eq]
  refine and_congr_right fun _ => ⟨fun k => ?_, fun k z _ => ?_⟩
  · have := k m hm
    rcases bit_cases (R x a) with ⟨r, _⟩ | ⟨_, e⟩
    · exact r
    · dsimp only at this; rw [bit_true am, e] at this; omega
  · dsimp only; rw [bit_true k]
    rcases bit_cases (R z a) with ⟨_, e⟩ | ⟨_, e⟩ <;> omega

theorem le_top {i c x} (h : ∀ x, C.D i x → ¬C.lt c x) (hx : C.D i x) {y} (l : ¬C.lt x y) :
    ¬C.lt c y := fun k => by
  rcases C.tri c x with e | e | e
  · exact h x hx e
  · exact l (e ▸ k)
  · exact l (C.trans e k)

/-- A bounded class available without parameters is a row beyond any label. -/
theorem late_unary {A : U → Prop} (hA : C.Avail (fun x _ => A x)) {b : U}
    (hb : ∀ x, A x → ¬C.lt b x) (h : U) : ∃ t, C.lt h t ∧ ∀ x, C.E t x ↔ A x := by
  obtain ⟨i, _, hbi, hhi⟩ := C.common b h
  have done : ∀ t, C.D (i+1) t → (∀ x, C.D (i+2) x → (C.E t x ↔ A x)) → ∀ x, C.E t x ↔ A x := by
    intro t ht r x
    apply Classical.byContradiction
    intro n
    have hX : C.Avail (fun x t => ¬(C.E t x ↔ A x)) := Def.avail <| by
      refine .not (.bi (.mem (.var 1) (.var 0)) (.rel hA (.var 0) (.var 0)))
    obtain ⟨y, hy, k, _⟩ := hX.least ht ⟨x, n⟩
    exact k (r y hy)
  by_cases ne : ∃ x, A x
  · obtain ⟨m, hm, am, _⟩ := hA.least hbi ne
    have f := face (C := C) (R := fun x _ => A x) (j := i+2) (a := b) (i+2)
      ⟨m, mono (by omega) hm, am⟩
    obtain ⟨t, ht, l, r⟩ := C.late hbi (hA (i+2) (i+2)) fun x k => ⟨b, hbi, hb x ((f x).1 k).2⟩
    exact ⟨t, l h hhi, done t ht fun x hx => (r x hx).trans
      ((f x).trans ⟨fun k => k.2, fun k => ⟨hx, k⟩⟩)⟩
  · obtain ⟨t, ht, l, r⟩ := C.empty i
    exact ⟨t, l h hhi, done t ht fun x hx =>
      ⟨fun k => absurd k (r x hx), fun k => absurd ⟨x, k⟩ ne⟩⟩

/-- Every bounded class definable with parameters is a row beyond any label. -/
theorem late_row {A : U → Prop} (hA : C.Def Any (fun e : Fin 1 → U => A (e 0))) {b : U}
    (hb : ∀ x, A x → ¬C.lt b x) (h : U) : ∃ t, C.lt h t ∧ ∀ x, C.E t x ↔ A x := by
  obtain ⟨R, d, hR, r⟩ := hA.section
  apply Classical.byContradiction
  intro none
  let Off : U → Prop := fun c => (∃ b, ∀ x, R x c → ¬C.lt b x) ∧
    ∃ h, ∀ t, C.lt h t → ¬∀ x, C.E t x ↔ R x c
  have hO : C.Def C.Pt (fun e : Fin 1 → U => Off (e 0)) := by
    show C.Def C.Pt (fun e : Fin 1 → U => (∃ b, ∀ x, R x (e 0) → ¬C.lt b x) ∧
      ∃ h, ∀ t, C.lt h t → ¬∀ x, C.E t x ↔ R x (e 0))
    dfn
  obtain ⟨c, hc, ⟨⟨b0, b1⟩, h0, no⟩, _⟩ := hO.least_pt ⟨d, ⟨b, fun x k => hb x ((r x).1 k)⟩,
    h, fun t l k => none ⟨t, l, fun x => (k x).trans (r x)⟩⟩
  have hU : C.Avail (fun x _ => R x c) := Def.avail (by
    exact .rel hR (.var 0) (.con hc))
  obtain ⟨t, l, k⟩ := late_unary hU b1 h0
  exact no t l k

/-- **The bound from clause (b).** Take a family of rows defined without
parameters, depending only on the row and avoiding six definable labels.
Suppose any two different rows of the family indexed in `D (i+1)` differ below
`h` on `D (i+2+s)`, and are nested below `h`. Then the union of the family is
bounded. -/
theorem bounded_family {Φ : U → Prop} (hΦ : C.Def C.Pt (fun e : Fin 1 → U => Φ (e 0)))
    (inv : ∀ t t', (∀ k, C.E t k ↔ C.E t' k) → Φ t → Φ t')
    {z : Fin 6 → U} (hz : ∀ i, C.Pt (z i)) (inj : ∀ i j, z i = z j → i = j)
    (av : ∀ t, Φ t → ∀ i, ¬C.E t (z i)) (h : U)
    (nest : ∀ i, 3 ≤ i → C.D i h → ∀ t t', C.D (i+1) t → C.D (i+1) t' → Φ t → Φ t' →
      (¬∀ k, C.E t k ↔ C.E t' k) →
      (∃ k, C.D (i+2+s) k ∧ ¬C.lt h k ∧ ¬(C.E t k ↔ C.E t' k)) ∧
        ((∀ k, ¬C.lt h k → C.E t k → C.E t' k) ∨ ∀ k, ¬C.lt h k → C.E t' k → C.E t k)) :
    ∃ g, ∀ t, Φ t → ∀ k, C.E t k → ¬C.lt g k := by
  -- A sample containing the fixed labels.
  obtain ⟨i, hi, hh, hzi⟩ : ∃ i, 3 ≤ i ∧ C.D i h ∧ ∀ j, C.D i (z j) := by
    have : ∀ n (f : Fin n → U), ∃ i, ∀ j, C.D i (f j) := by
      intro n
      induction n with
      | zero => intro f; exact ⟨0, fun j => j.elim0⟩
      | succ n ih =>
        intro f
        obtain ⟨a, ha⟩ := ih (fun j => f j.succ)
        obtain ⟨b, hb⟩ := C.cover (f 0)
        exact ⟨a+b, fun j => Fin.cases (mono (by omega) hb) (fun j => mono (by omega) (ha j)) j⟩
    obtain ⟨a, ha⟩ := this 6 z
    obtain ⟨b, hb⟩ := C.cover h
    exact ⟨a+b+3, by omega, mono (by omega) hb, fun j => mono (by omega) (ha j)⟩
  obtain ⟨c, hc, tc⟩ := C.top i
  obtain ⟨g, hg, tg⟩ := C.top (i+1)
  let Edge (j : Fin 6) (t : U) : Prop := ∀ k, C.E t k ↔ k = z j ∨ k = z (j+1)
  have hEdge : ∀ (j : Fin 6) {n} {τ : (Fin n → U) → U}, Term C.Pt τ →
      C.Def C.Pt (fun e => Edge j (τ e)) := by
    intro j n τ hτ
    have a := hz j
    have b := hz (j+1)
    refine Def.sub1 (P := Edge j) ?_ hτ
    show C.Def C.Pt (fun e : Fin 1 → U => ∀ k, C.E (e 0) k ↔ k = z j ∨ k = z (j+1))
    dfn
  let X : U → U → Prop := fun t c => C.lt c t ∧ (Φ t ∨ ∃ j, Edge j t) ∧
    ∀ r, C.lt c r → C.lt r t → ¬∀ k, C.E r k ↔ C.E t k
  have hX : C.Avail X := Def.avail <| by
    refine .and (.lt (.var 1) (.var 0)) (.and (.or (hΦ.sub1 (.var 0))
      (.fin fun j => hEdge j (.var 0))) ?_)
    dfn
  -- First copies above `c` are determined by their rows.
  have same : ∀ {t t'}, X t c → X t' c → (∀ k, C.E t k ↔ C.E t' k) → t = t' := by
    intro t t' a b e
    rcases C.tri t t' with l | l | l
    · exact absurd e (b.2.2 t a.1 l)
    · exact l
    · exact absurd (fun k => (e k).symm) (a.2.2 t' b.1 l)
  -- The six cycle rows occur in `D (i+1)`.
  have cyc : ∀ j, ∃ y, C.D (i+1) y ∧ X y c ∧ Edge j y := by
    intro j
    have hZ : C.Avail (fun t c => C.lt c t ∧ Edge j t) :=
      Def.avail (.and (.lt (.var 1) (.var 0)) (hEdge j (.var 0)))
    have hU : C.Avail (fun x _ => x = z j ∨ x = z (j+1)) :=
      Def.avail (.or (.eq (.var 0) (.con (hz j))) (.eq (.var 0) (.con (hz (j+1)))))
    obtain ⟨t, l, e⟩ := late_unary (b := c) hU (fun x k => by
      rcases k with k | k <;> exact k ▸ tc _ (hzi _)) c
    obtain ⟨y, hy, ⟨ly, ey⟩, m⟩ := hZ.least hc ⟨t, l, e⟩
    exact ⟨y, hy, ⟨ly, .inr ⟨j, ey⟩, fun r lr hr e' =>
      m r ⟨lr, fun k => (e' k).trans (ey k)⟩ hr⟩, ey⟩
  let y j := (cyc j).choose
  have hy : ∀ j, C.D (i+1) (y j) ∧ X (y j) c ∧ Edge j (y j) := fun j => (cyc j).choose_spec
  have f := face (C := C) (R := X) (j := i+2) (a := c) (i+2)
    ⟨y 0, mono (by omega) (hy 0).1, (hy 0).2.1⟩
  have bound := C.six hc tc (hX (i+2) (i+2)) (fun x k => ((f x).1 k).2.1) <| by
    refine ⟨z, y, inj, fun j => ⟨mono (by omega) (hzi j), tc _ (hzi j)⟩,
      fun j => ⟨(hy j).1, (f _).2 ⟨mono (by omega) (hy j).1, (hy j).2.1⟩⟩,
      fun j k _ => (hy j).2.2 k, fun t ⟨_, ht⟩ => ?_,
      fun k => C.D (i+2+s) k ∧ ¬C.lt h k, fun k hk => ⟨hk.1, le_top tc hh hk.2⟩, ?_⟩
    · have ht := ((f t).1 ht).2
      rcases ht.2.1 with a | ⟨j, a⟩
      · exact .inr (av t a)
      · exact .inl ⟨j, same ht (hy j).2.1 fun k => (a k).trans ((hy j).2.2 k).symm⟩
    · rintro t t' ⟨ht, a⟩ ⟨ht', a'⟩ n n' ne
      have a := ((f t).1 a).2
      have a' := ((f t').1 a').2
      have isΦ : ∀ {t}, X t c → (∀ i, ¬C.E t (z i)) → Φ t := by
        intro t a n
        rcases a.2.1 with b | ⟨j, b⟩
        · exact b
        · exact absurd ((b _).2 (.inl rfl)) (n j)
      obtain ⟨⟨k, hk, lk, d⟩, o⟩ := nest i hi hh t t' ht ht' (isΦ a n) (isΦ a' n')
        (fun e => ne (same a a' e))
      exact ⟨⟨k, ⟨hk, lk⟩, d⟩, o.imp (fun o k hk => o k hk.2) (fun o k hk => o k hk.2)⟩
  -- The least index of a row passing `g` would be a first copy.
  refine ⟨g, fun t pt k ek lk => ?_⟩
  have hZ : C.Avail (fun t g => Φ t ∧ ∃ k, C.E t k ∧ C.lt g k) :=
    Def.avail (.and (hΦ.sub1 (.var 0)) (by dfn))
  obtain ⟨t0, h0, ⟨p0, k0, e0, l0⟩, m0⟩ := hZ.least hg ⟨t, pt, k, ek, lk⟩
  have l1 : C.lt g t0 := C.trans l0 (C.E_lt e0)
  have l2 : C.lt c t0 := by
    rcases C.tri c g with l | l | l
    · exact C.trans l l1
    · exact l ▸ l1
    · exact absurd l (tg c (mono (by omega) hc))
  obtain ⟨g', hg', lg⟩ := bound t0 ((f t0).2 ⟨h0, l2, .inl p0, fun r _ lr e =>
    m0 r ⟨inv t0 r (fun k => (e k).symm) p0, k0, (e k0).2 e0, l0⟩ lr⟩)
  exact le_top tg hg' lg l1

end SetChain
end Samples

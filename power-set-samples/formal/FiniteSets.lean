import OmegaModel
import Shadow

/-! Finite sets of ordinals inside a model of ZFC. They have increasing
enumerations by natural numbers of the model, and the requests of a finite
sample have a finite set of answers. -/

open Classical

set_option linter.unusedSectionVars false

namespace Samples.Uni
open Existence (T)
variable {M : Type u} [Uni M]

/-- Finite sets, by induction on subsets. -/
def Fi (U : M) : Prop := ∀ F, (∀ z, IsZero Uni.mem z → z ε F) →
  (∀ s t x, s ε F → x ε U → (∀ y, y ε t ↔ y ε s ∨ y = x) → t ε F) → U ε F
theorem cl_fi : C1 (Fi (M := M)) := by show Cl _; unfold Fi; cl
macro_rules | `(tactic| cl_atom) => `(tactic| (with_reducible refine Cl.of1 (P := Fi) cl_fi ?_) <;> vt)

theorem Fi.ind {U : M} (h : Fi U) {P : M → Prop} (hP : C1 P) (h0 : ∀ z, IsZero Uni.mem z → P z)
    (hs : ∀ s t x, P s → x ε U → (∀ y, y ε t ↔ y ε s ∨ y = x) → P t) : P U := by
  obtain ⟨p, hp⟩ := ex_pow U
  obtain ⟨F, hF⟩ := sep hP p
  refine ((hF U).1 (h F (fun z hz => (hF z).2 ⟨(hp z).2 fun y hy => absurd hy (hz y), h0 z hz⟩) fun s t x k hx ht => ?_)).2
  obtain ⟨k1, k2⟩ := (hF s).1 k
  exact (hF t).2 ⟨(hp t).2 fun y hy => ((ht y).1 hy).elim ((hp s).1 k1 y) fun e => e ▸ hx, hs s t x k2 hx ht⟩
theorem fi_zero {z : M} (h : IsZero Uni.mem z) : Fi z := fun _ a _ => a z h
theorem Fi.ins {s t x : M} (h : Fi s) (ht : ∀ y, y ε t ↔ y ε s ∨ y = x) : Fi t := fun F a k =>
  k s t x (h F a fun s' t' x' hs hx => k s' t' x' hs ((ht x').2 (.inl hx))) ((ht x).2 (.inr rfl)) ht
theorem Fi.sub {s : M} (h : Fi s) : ∀ t, (∀ y, y ε t → y ε s) → Fi t := by
  refine h.ind (P := fun s => ∀ t, (∀ y, y ε t → y ε s) → Fi t) (by show Cl _; cl)
    (fun z hz t ht => fi_zero fun y hy => hz y (ht y hy)) fun s s' x ih _ hs' t ht => ?_
  obtain ⟨r, hr⟩ := sep (P := fun y => y ≠ x) (by show Cl _; unfold Ne; cl) t
  have fr : Fi r := ih r fun y hy => ((hs' y).1 (ht y ((hr y).1 hy).1)).resolve_right ((hr y).1 hy).2
  by_cases hx : x ε t
  · refine fr.ins (x := x) fun y => ⟨fun hy => ?_, fun hy => ?_⟩
    · by_cases e : y = x
      · exact .inr e
      · exact .inl ((hr y).2 ⟨hy, e⟩)
    · rcases hy with hy | rfl
      · exact ((hr y).1 hy).1
      · exact hx
  · obtain rfl : t = r := ext fun y => ⟨fun hy => (hr y).2 ⟨hy, fun e => hx (e ▸ hy)⟩, fun hy => ((hr y).1 hy).1⟩
    exact fr
theorem Fi.un {a b : M} (ha : Fi a) (hb : Fi b) : ∀ u, (∀ y, y ε u ↔ y ε a ∨ y ε b) → Fi u := by
  refine ha.ind (P := fun a => ∀ u, (∀ y, y ε u ↔ y ε a ∨ y ε b) → Fi u) (by show Cl _; cl)
    (fun z hz u hu => hb.sub u fun y hy => ((hu y).1 hy).resolve_left (hz y)) fun s t x ih _ ht u hu => ?_
  obtain ⟨v, hv⟩ := ex_un2 s b
  exact (ih v hv).ins (x := x) fun y => by rw [hu, ht, hv]; tauto
theorem fi_num : ∀ x : M, Num Uni.mem x → Fi x := num_ind cl_fi (fun _ => fi_zero) fun _ _ _ h s => h.ins s
theorem fi_one (x : M) : ∃ s, Fi s ∧ ∀ y, y ε s ↔ y = x := by
  obtain ⟨z, hz⟩ := ex_emp (M := M)
  obtain ⟨s, hs⟩ := ex_ins z x
  exact ⟨s, (fi_zero hz).ins hs, fun y => (hs y).trans (or_iff_right (hz y))⟩

/-- Finite sets of numbers are bounded. -/
theorem Fi.bound {s : M} (h : Fi s) : ∃ b : Om M, ∀ k : Om M, k.1 ε s → k < b := by
  have : ∃ b, Num Uni.mem b ∧ ∀ k, Num Uni.mem k → k ε s → k ε b := by
    refine h.ind (P := fun s => ∃ b, Num Uni.mem b ∧ ∀ k, Num Uni.mem k → k ε s → k ε b) (by show Cl _; cl)
      (fun z hz => ⟨z, num_zero hz, fun k _ hk => absurd hk (hz k)⟩) ?_
    rintro s t x ⟨b, hb, k⟩ _ ht
    by_cases hx : Num Uni.mem x
    · let b' : Om M := ⟨b, hb⟩
      let x' : Om M := ⟨x, hx⟩
      refine ⟨(max b' x'.succ).1, (max b' x'.succ).2, fun y ny hy => ?_⟩
      let y' : Om M := ⟨y, ny⟩
      show y' < max b' x'.succ
      rcases (ht y).1 hy with hy | rfl
      · exact lt_of_lt_of_le (show y' < b' from k y ny hy) (le_max_left _ _)
      · exact lt_of_lt_of_le (show y' < x'.succ from (Om.succ_spec x' y).2 (.inr rfl)) (le_max_right _ _)
    · exact ⟨b, hb, fun y ny hy => ((ht y).1 hy).elim (k y ny) fun e => absurd (e ▸ ny) hx⟩
  obtain ⟨b, hb, k⟩ := this
  exact ⟨⟨b, hb⟩, fun y hy => k y.1 y.2 hy⟩

/-- Finite sets of ordinals. -/
def FO (Q : M) : Prop := Fi Q ∧ ∀ x, x ε Q → IsOrd x
theorem cl_FO : C1 (FO (M := M)) := by show Cl _; unfold FO; cl
macro_rules | `(tactic| cl_atom) => `(tactic| (with_reducible refine Cl.of1 (P := FO) cl_FO ?_) <;> vt)

theorem FO.max {s : M} (h : FO s) (ne : ∃ x, x ε s) : ∃ m : Od M, m.1 ε s ∧ ∀ x : Od M, x.1 ε s → x ≤ m := by
  have := h.1.ind (P := fun s => (∀ x, x ε s → IsOrd x) → (∃ x, x ε s) → ∃ m, (IsOrd m ∧ m ε s) ∧ ∀ x, IsOrd x → x ε s → x ε m ∨ x = m)
    (by show Cl _; cl) (fun z hz _ ⟨x, hx⟩ => absurd hx (hz x)) (by
      rintro s t x ih _ ht ot _
      have ox := ot x ((ht x).2 (.inr rfl))
      by_cases ne : ∃ y, y ε s
      · obtain ⟨m, ⟨om, hm⟩, l⟩ := ih (fun y hy => ot y ((ht y).2 (.inl hy))) ne
        rcases le_total (⟨x, ox⟩ : Od M) ⟨m, om⟩ with k | k
        · exact ⟨m, ⟨om, (ht m).2 (.inl hm)⟩, fun y oy hy => ((ht y).1 hy).elim (l y oy) fun e => e ▸ le_def.1 k⟩
        · refine ⟨x, ⟨ox, (ht x).2 (.inr rfl)⟩, fun y oy hy => ((ht y).1 hy).elim (fun hy => ?_) .inr⟩
          exact le_def.1 (le_trans (le_def.2 (l y oy hy) : (⟨y, oy⟩ : Od M) ≤ ⟨m, om⟩) k)
      · exact ⟨x, ⟨ox, (ht x).2 (.inr rfl)⟩, fun y _ hy => ((ht y).1 hy).elim (fun hy => absurd ⟨y, hy⟩ ne) .inr⟩) h.2 ne
  obtain ⟨m, ⟨om, hm⟩, l⟩ := this
  exact ⟨⟨m, om⟩, hm, fun x hx => le_def.2 (l x.1 x.2 hx)⟩
theorem FO.un {a b u : M} (ha : FO a) (hb : FO b) (hu : ∀ y, y ε u ↔ y ε a ∨ y ε b) : FO u :=
  ⟨ha.1.un hb.1 u hu, fun x hx => ((hu x).1 hx).elim (ha.2 x) (hb.2 x)⟩
theorem FO.sub {s t : M} (h : FO s) (k : ∀ y, y ε t → y ε s) : FO t := ⟨h.1.sub t k, fun x hx => h.2 x (k x hx)⟩
theorem FO.one (x : Od M) : ∃ s, FO s ∧ ∀ y, y ε s ↔ y = x.1 := by
  obtain ⟨s, h, k⟩ := fi_one x.1
  exact ⟨s, ⟨h, fun y hy => (k y).1 hy ▸ x.2⟩, k⟩
theorem FO.two (x y : Od M) : ∃ s, FO s ∧ x.1 ε s ∧ y.1 ε s := by
  obtain ⟨a, ha, ka⟩ := FO.one x
  obtain ⟨b, hb, kb⟩ := FO.one y
  obtain ⟨u, hu⟩ := ex_un2 a b
  exact ⟨u, ha.un hb hu, (hu _).2 (.inl ((ka _).2 rfl)), (hu _).2 (.inr ((kb _).2 rfl))⟩

/-- `e` enumerates the members of `U` below `α` in increasing order, by the
numbers less than `m`. -/
def En (U α m e : M) : Prop := (∀ k, k ε m → ∃ u, OnPair Uni.mem e k u) ∧ (∀ u, u ε U → u ε α → ∃ k, OnPair Uni.mem e k u) ∧
  (∀ k u, OnPair Uni.mem e k u → k ε m ∧ u ε U ∧ u ε α) ∧
  ∀ k u k' u', OnPair Uni.mem e k u → OnPair Uni.mem e k' u' → (k ε k' ↔ u ε u')

theorem FO.enum {U : M} (h : FO U) (α : Od M) : ∃ (m : Om M) (e : M), En U α.1 m.1 e := by
  by_contra n
  obtain ⟨α, hα, l⟩ := least (P := fun α => ¬∃ m, Num Uni.mem m ∧ ∃ e, En U α m e) (by show Cl _; unfold En; cl)
    ⟨α, fun ⟨m, hm, e, k⟩ => n ⟨⟨m, hm⟩, e, k⟩⟩
  refine hα ?_
  obtain ⟨V, hV⟩ := sep (P := fun u => u ε α.1) (by show Cl _; cl) U
  by_cases ne : ∃ x, x ε V
  · obtain ⟨u0, hu0, top⟩ := (h.sub fun y hy => ((hV y).1 hy).1).max ne
    obtain ⟨hU, hl⟩ := (hV _).1 hu0
    have : ∃ m, Num Uni.mem m ∧ ∃ e, En U u0.1 m e := by
      by_contra q; exact absurd (l u0 q) (not_le.2 hl)
    obtain ⟨m, hm, e, a, b, c, o⟩ := this
    obtain ⟨m', sm⟩ := axm.exists_succ m
    obtain ⟨e', he'⟩ := axm.insert_pair e m u0.1
    refine ⟨m', num_succ hm sm, e', fun k hk => ?_, fun u hu hu' => ?_, fun k u k' => ?_, fun k u k' u' p q => ?_⟩
    · rcases (sm k).1 hk with hk | rfl
      · exact (a k hk).imp fun u r => (he' _ _).2 (.inl r)
      · exact ⟨_, (he' _ _).2 (.inr ⟨rfl, rfl⟩)⟩
    · rcases le_def.1 (top ⟨u, h.2 u hu⟩ ((hV u).2 ⟨hu, hu'⟩)) with r | r
      · exact (b u hu r).imp fun k r => (he' _ _).2 (.inl r)
      · exact ⟨m, (he' _ _).2 (.inr ⟨rfl, r⟩)⟩
    · rcases (he' _ _).1 k' with r | ⟨rfl, rfl⟩
      · obtain ⟨r1, r2, r3⟩ := c k u r
        exact ⟨(sm k).2 (.inl r1), r2, α.2.tr r3 hl⟩
      · exact ⟨(sm _).2 (.inr rfl), hU, hl⟩
    · rcases (he' _ _).1 p with p | ⟨rfl, rfl⟩ <;> rcases (he' _ _).1 q with q | ⟨rfl, rfl⟩
      · exact o k u k' u' p q
      · exact iff_of_true (c k u p).1 (c k u p).2.2
      · exact iff_of_false (axm.asymm (c k' u' q).1) (axm.asymm (c k' u' q).2.2)
      · exact iff_of_false (irr _) (irr _)
  · obtain ⟨z, hz⟩ := ex_emp (M := M)
    have no : ∀ k u, ¬OnPair Uni.mem z k u := fun k u ⟨p, _, hp⟩ => hz p hp
    exact ⟨z, num_zero hz, z, fun k hk => absurd hk (hz k), fun u hu hu' => absurd ⟨u, (hV u).2 ⟨hu, hu'⟩⟩ ne,
      fun k u r => absurd r (no k u), fun k u _ _ r => absurd r (no k u)⟩

/-! ### Finitely many requests -/

theorem requests {ι : Type*} [Finite ι] {P : ι → M → M → M → Prop} (hP : ∀ i, C3 (P i))
    (mono : ∀ i a c {Q Q'}, (∀ y, y ε Q → y ε Q') → P i a c Q → P i a c Q')
    (ans : ∀ i (a c : Od M), ∃ Q, FO Q ∧ P i a.1 c.1 Q) {D : M} (hD : FO D) :
    ∃ Q, FO Q ∧ ∀ i, ∀ a, a ε D → ∀ c, c ε D → P i a c Q := by
  -- one request for each member of a finite set
  have step : ∀ {P : M → M → Prop}, C2 P → (∀ a {Q Q'}, (∀ y, y ε Q → y ε Q') → P a Q → P a Q') →
      (∀ a, a ε D → ∃ Q, FO Q ∧ P a Q) → ∃ Q, FO Q ∧ ∀ a, a ε D → P a Q := by
    intro P hP mono ans
    refine hD.1.ind (P := fun s => ∃ Q, FO Q ∧ ∀ a, a ε s → P a Q) (by show Cl _; cl)
      (fun z hz => ⟨z, ⟨fi_zero hz, fun x hx => absurd hx (hz x)⟩, fun a ha => absurd ha (hz a)⟩) ?_
    rintro s t x ⟨Q, hQ, k⟩ hx ht
    obtain ⟨Q', hQ', k'⟩ := ans x hx
    obtain ⟨u, hu⟩ := ex_un2 Q Q'
    refine ⟨u, hQ.un hQ' hu, fun a ha => ?_⟩
    rcases (ht a).1 ha with ha | rfl
    · exact mono a (fun y hy => (hu y).2 (.inl hy)) (k a ha)
    · exact mono a (fun y hy => (hu y).2 (.inr hy)) k'
  have each : ∀ i, ∃ Q : {Q : M // FO Q}, ∀ a, a ε D → ∀ c, c ε D → P i a c Q.1 := fun i => by
    have hi := hP i
    obtain ⟨Q, hQ, k⟩ := step (P := fun a Q => ∀ c, c ε D → P i a c Q) (by show Cl _; cl)
      (fun a _ _ l h c hc => mono i a c l (h c hc)) fun a ha =>
        step (P := fun c Q => P i a c Q) (by show Cl _; cl) (fun c _ _ l h => mono i a c l h) fun c hc =>
          ans i ⟨a, hD.2 a ha⟩ ⟨c, hD.2 c hc⟩
    exact ⟨⟨Q, hQ⟩, k⟩
  have : Nonempty {Q : M // FO Q} := ⟨⟨D, hD⟩⟩
  obtain ⟨Q, k⟩ := fin_dir (le := fun Q Q' : {Q : M // FO Q} => ∀ y, y ε Q.1 → y ε Q'.1) (fun a b => by
    obtain ⟨u, hu⟩ := ex_un2 a.1 b.1
    exact ⟨⟨u, a.2.un b.2 hu⟩, fun y hy => (hu y).2 (.inl hy), fun y hy => (hu y).2 (.inr hy)⟩)
    (P := fun i Q => ∀ a, a ε D → ∀ c, c ε D → P i a c Q.1) (fun i _ _ l h a ha c hc => mono i a c l (h a ha c hc)) each
  exact ⟨Q.1, Q.2, k⟩

/-- Types over the ordinals as an order with rows. -/
theorem typ_eq (E : M → M → Prop) : ∀ r (x y : Od M), typ (fun x y : Od M => E x.1 y.1) r x y = tyO E r x y
  | 0, _, _ => rfl
  | r+1, x, y => by
    refine Prod.ext (typ_eq E r x y) (Set.ext fun p => ⟨?_, ?_⟩)
    · rintro ⟨z, _, rfl⟩; exact ⟨z.1, z.2, Prod.ext (typ_eq E r x z) (typ_eq E r z y)⟩
    · rintro ⟨z, hz, rfl⟩; exact ⟨⟨z, hz⟩, trivial, Prod.ext (typ_eq E r x ⟨z, hz⟩).symm (typ_eq E r ⟨z, hz⟩ y).symm⟩

/-- **Every finite sample has a finite set of answers.** -/
theorem exists_good (R : ℕ) : ∃ E : M → M → Prop, C2 E ∧ (∀ (t : Od M) (x : M), E t.1 x → x ε t.1) ∧
    ∀ D, FO D → ∃ Q, FO Q ∧ ∀ D', (∀ y, y ε Q → y ε D') →
      Good (fun x y : Od M => E x.1 y.1) R (fun x => x.1 ε D) fun x => x.1 ε D' := by
  obtain ⟨E, hE, low, late, twins⟩ := exists_rows M R
  refine ⟨E, hE, low, fun D hD => ?_⟩
  have := Existence.T.finite R
  let t x y := ty Uni.mem E IsOrd R x y
  have ht : ∀ Θ : Set (T R), C2 fun x y => t x y ∈ Θ := cl_tyO hE R
  have hτ : ∀ τ : T R, C2 fun x y => t x y = τ := fun τ => cl_tyO hE R {τ}
  have m : ∀ {A : M → Prop} {Q Q' : M}, (∀ y, y ε Q → y ε Q') → (∃ x, x ε Q ∧ A x) → ∃ x, x ε Q' ∧ A x :=
    fun l ⟨x, h, k⟩ => ⟨x, l x h, k⟩
  have one : ∀ {A : M → Prop} (x : Od M), A x.1 → ∃ Q, FO Q ∧ ∃ x, x ε Q ∧ A x := fun x h =>
    let ⟨s, a, k⟩ := FO.one x; ⟨s, a, x.1, (k _).2 rfl, h⟩
  obtain ⟨z0, hz0⟩ := ex_emp (M := M)
  have none : FO z0 := ⟨fi_zero hz0, fun x hx => absurd hx (hz0 x)⟩
  obtain ⟨Q1, f1, h1⟩ := requests (P := fun (p : T R × T R) a c Q => (∃ z, IsOrd z ∧ t a z = p.1 ∧ t z c = p.2) →
      ∃ z, z ε Q ∧ t a z = p.1 ∧ t z c = p.2) (fun p => .imp
      (.ex (.and (.of1 cl_ord (.var 0)) (.and (.of2 (hτ p.1) (.var 1) (.var 0)) (.of2 (hτ p.2) (.var 0) (.var 2)))))
      (.ex (.and (.mem (.var 0) (.var 3)) (.and (.of2 (hτ p.1) (.var 1) (.var 0)) (.of2 (hτ p.2) (.var 0) (.var 2))))))
    (fun p a c _ _ l h k => m l (h k)) (fun p a c => by
      by_cases q : ∃ z, IsOrd z ∧ t a.1 z = p.1 ∧ t z c.1 = p.2
      · obtain ⟨z, o, k⟩ := q
        obtain ⟨Q, h, k⟩ := one (A := fun z => t a.1 z = p.1 ∧ t z c.1 = p.2) ⟨z, o⟩ k
        exact ⟨Q, h, fun _ => k⟩
      · exact ⟨z0, none, fun k => absurd k q⟩) hD
  obtain ⟨Q2, f2, h2⟩ := requests (P := fun (Θ : Set (T R)) a c Q => (∃ x, IsOrd x ∧ t x a ∈ Θ) →
      ∃ x, x ε Q ∧ t x a ∈ Θ ∧ ∀ y, IsOrd y → t y a ∈ Θ → x ε y ∨ x = y) (fun Θ => by have := ht Θ; show Cl _; cl)
    (fun p a c _ _ l h k => m l (h k)) (fun Θ a c => by
      by_cases q : ∃ x, IsOrd x ∧ t x a.1 ∈ Θ
      · obtain ⟨x, o, k⟩ := q
        have := ht Θ
        obtain ⟨x, k, l⟩ := least (P := fun x => t x a.1 ∈ Θ) (by show Cl _; cl) ⟨⟨x, o⟩, k⟩
        obtain ⟨Q, h, k⟩ := one (A := fun x => t x a.1 ∈ Θ ∧ ∀ y, IsOrd y → t y a.1 ∈ Θ → x ε y ∨ x = y) x
          ⟨k, fun y oy hy => le_def.1 (l ⟨y, oy⟩ hy)⟩
        exact ⟨Q, h, fun _ => k⟩
      · exact ⟨z0, none, fun k => absurd k q⟩) hD
  obtain ⟨Q3, f3, h3⟩ := requests (P := fun (Θ : Set (T R)) a c Q => (∃ x, IsOrd x ∧ t x a ∈ Θ ∧ c ε x) →
      ∃ x, x ε Q ∧ t x a ∈ Θ ∧ c ε x) (fun Θ => by have := ht Θ; show Cl _; cl)
    (fun p a c _ _ l h k => m l (h k)) (fun Θ a c => by
      by_cases q : ∃ x, IsOrd x ∧ t x a.1 ∈ Θ ∧ c.1 ε x
      · obtain ⟨x, o, k⟩ := q
        obtain ⟨Q, h, k⟩ := one (A := fun x => t x a.1 ∈ Θ ∧ c.1 ε x) ⟨x, o⟩ k
        exact ⟨Q, h, fun _ => k⟩
      · exact ⟨z0, none, fun k => absurd k q⟩) hD
  obtain ⟨Q4, f4, h4⟩ := requests (P := fun (Θ : Set (T R)) a c Q => (∀ x, IsOrd x → t x a ∈ Θ → x ε c ∨ x = c) →
      ∃ s, s ε Q ∧ c ε s ∧ ∀ x, IsOrd x → (E s x ↔ t x a ∈ Θ)) (fun Θ => by have := ht Θ; show Cl _; cl)
    (fun p a c _ _ l h k => m l (h k)) (fun Θ a c => by
      by_cases q : ∀ x, IsOrd x → t x a.1 ∈ Θ → x ε c.1 ∨ x = c.1
      · obtain ⟨s, l, r⟩ := late Θ a c fun x hx => le_def.2 (q x.1 x.2 hx)
        obtain ⟨Q, h, k⟩ := one (A := fun s => c.1 ε s ∧ ∀ x, IsOrd x → (E s x ↔ t x a.1 ∈ Θ)) s ⟨l, fun x o => r ⟨x, o⟩⟩
        exact ⟨Q, h, fun _ => k⟩
      · exact ⟨z0, none, fun k => absurd k q⟩) hD
  obtain ⟨Q5, f5, h5⟩ := requests (P := fun (Θ : Set (T R)) a c Q => (∃ g, g ε Q ∧ ∀ x, IsOrd x → t x a ∈ Θ → x ε g ∨ x = g) ∨
      ∃ u v, (u ε Q ∧ v ε Q) ∧ (t u a ∈ Θ ∧ t v a ∈ Θ) ∧ ¬u = v ∧ ∀ k, k ε c ∨ k = c → (E u k ↔ E v k)) (fun Θ => by have := ht Θ; show Cl _; cl)
    (fun p a c _ _ l h => h.imp (m l) fun ⟨u, v, ⟨hu, hv⟩, k⟩ => ⟨u, v, ⟨l u hu, l v hv⟩, k⟩) (fun Θ a c => by
      by_cases q : ∀ β : Od M, ∃ x, β < x ∧ tyO E R x a ∈ Θ
      · obtain ⟨u, v, k, ne, r, _⟩ := twins Θ a c q
        obtain ⟨Q, h, hu, hv⟩ := FO.two u v
        exact ⟨Q, h, .inr ⟨u.1, v.1, ⟨hu, hv⟩, k, fun e => ne (Subtype.ext e), fun k hk =>
          r ⟨k, hk.elim c.2.mem fun e => e ▸ c.2⟩ (le_def.2 hk)⟩⟩
      · push Not at q
        obtain ⟨g, l⟩ := q
        obtain ⟨Q, h, k⟩ := one (A := fun g => ∀ x, IsOrd x → t x a.1 ∈ Θ → x ε g ∨ x = g) g fun x o hx =>
          le_def.1 (not_lt.1 fun k => l ⟨x, o⟩ k hx)
        exact ⟨Q, h, .inl k⟩) hD
  obtain ⟨V1, g1⟩ := ex_un2 Q1 Q2
  obtain ⟨V2, g2⟩ := ex_un2 V1 Q3
  obtain ⟨V3, g3⟩ := ex_un2 V2 Q4
  obtain ⟨V4, g4⟩ := ex_un2 V3 Q5
  refine ⟨V4, (((f1.un f2 g1).un f3 g2).un f4 g3).un f5 g4, fun D' l => ?_⟩
  have l5 : ∀ y, y ε Q5 → y ε D' := fun y h => l y ((g4 y).2 (.inr h))
  have l' : ∀ y, y ε V3 → y ε D' := fun y h => l y ((g4 y).2 (.inl h))
  have l4 : ∀ y, y ε Q4 → y ε D' := fun y h => l' y ((g3 y).2 (.inr h))
  have l' : ∀ y, y ε V2 → y ε D' := fun y h => l' y ((g3 y).2 (.inl h))
  have l3 : ∀ y, y ε Q3 → y ε D' := fun y h => l' y ((g2 y).2 (.inr h))
  have l' : ∀ y, y ε V1 → y ε D' := fun y h => l' y ((g2 y).2 (.inl h))
  have l2 : ∀ y, y ε Q2 → y ε D' := fun y h => l' y ((g1 y).2 (.inr h))
  have l1 : ∀ y, y ε Q1 → y ε D' := fun y h => l' y ((g1 y).2 (.inl h))
  have o := fun y (h : y ε Q1) => f1.2 y h
  refine ⟨fun x y hx hy z => ?_, fun a ha Θ ⟨x, hx⟩ => ?_, fun a c ha hc Θ ⟨x, hx, lx⟩ => ?_, fun a c ha hc Θ h => ?_,
    fun a c ha hc Θ => ?_⟩ <;> simp only [typ_eq] at *
  · obtain ⟨z', h, k⟩ := h1 (_, _) x.1 hx y.1 hy ⟨z.1, z.2, rfl, rfl⟩
    exact ⟨⟨z', f1.2 z' h⟩, l1 z' h, k⟩
  · obtain ⟨x, h, k, r⟩ := h2 Θ a.1 ha a.1 ha ⟨x.1, x.2, hx⟩
    exact ⟨⟨x, f2.2 x h⟩, l2 x h, k, fun y hy => le_def.2 (r y.1 y.2 hy)⟩
  · obtain ⟨x, h, k⟩ := h3 Θ a.1 ha c.1 hc ⟨x.1, x.2, hx, lx⟩
    exact ⟨⟨x, f3.2 x h⟩, l3 x h, k⟩
  · obtain ⟨s, h, k, r⟩ := h4 Θ a.1 ha c.1 hc fun x o hx => le_def.1 (h ⟨x, o⟩ hx)
    exact ⟨⟨s, f4.2 s h⟩, l4 s h, k, fun x => r x.1 x.2⟩
  · rcases h5 Θ a.1 ha c.1 hc with ⟨g, h, k⟩ | ⟨u, v, ⟨hu, hv⟩, k, ne, r⟩
    · exact .inl ⟨⟨g, f5.2 g h⟩, l5 g h, fun x hx => le_def.2 (k x.1 x.2 hx)⟩
    · exact .inr ⟨⟨u, f5.2 u hu⟩, ⟨v, f5.2 v hv⟩, ⟨l5 u hu, l5 v hv⟩, k, fun e => ne (congrArg Subtype.val e),
        fun k hk => r k.1 (le_def.1 hk)⟩

end Samples.Uni

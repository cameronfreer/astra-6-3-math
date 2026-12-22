import Mathlib.Order.Basic
import Lists
import Internal

/-! An ultraproduct of stages is a chain with all the clauses. This is the
argument of `Lists`, for labels of any type. -/

open Classical

set_option linter.unusedSectionVars false

namespace Samples

/-- Stages of unbounded length on one type of labels. -/
structure Stages (U : Type u) where
  S : ℕ → Stage U
  long : ∀ k, k ≤ (S k).d

/-- A minimum of finitely many integer values. -/
theorem Stage.exists_prod {U : Type u} (S : Stage U) {i A B} (hi : i < S.d)
    (hA : S.Vis (i+1) A) (hB : S.Vis (i+1) B) : ∃ T, S.Vis i T ∧ ∀ x y, S.D i x → S.D i y →
      (∃ z, S.D (i+1) z ∧ T x y = A x z + B z y) ∧ ∀ z, S.D (i+1) z → T x y ≤ A x z + B z y := by
  obtain ⟨L, hL⟩ := S.bounded hA
  obtain ⟨L', hL'⟩ := S.bounded hB
  have h : ∀ x y, ∃ t : ℤ, S.D i x → S.D i y → (∃ z, S.D (i+1) z ∧ t = A x z + B z y) ∧
      ∀ z, S.D (i+1) z → t ≤ A x z + B z y := fun x y => by
    by_cases k : S.D i x ∧ S.D i y
    · obtain ⟨z, hz, l⟩ := exists_min (S.D (i+1)) (fun z => A x z + B z y + L + L')
        ⟨S.p, S.mono_le (Nat.zero_le _) S.p_mem⟩ fun z hz => by
          have := hL x z (S.mono k.1) hz; have := hL' z y hz (S.mono k.2); omega
      exact ⟨A x z + B z y, fun _ _ => ⟨⟨z, hz, rfl⟩, fun w hw => by have := l w hw; omega⟩⟩
    · exact ⟨0, fun a b => absurd ⟨a, b⟩ k⟩
  choose T hT using h
  exact ⟨T, S.prod hi hA hB hT, hT⟩

theorem Stage.exists_face {U : Type u} (S : Stage U) {i A a} (ha : S.D i a) (hA : S.Vis i A) :
    ∃ m, S.toTables.Face i A a m := by
  obtain ⟨L, hL⟩ := S.bounded hA
  obtain ⟨x, hx, l⟩ := exists_min (S.D i) (fun x => (L:ℤ) - A x a)
    ⟨S.p, S.mono_le (Nat.zero_le _) S.p_mem⟩ fun x hx => by have := hL x a hx ha; omega
  exact ⟨x, hx, fun z hz => by have := l z hz; omega⟩

namespace Stages
variable {U : Type u} (L : Stages U) (F : Ultra)

def eqv (U : Type u) (F : Ultra) : Setoid (ℕ → U) where
  r f g := F.big fun k => f k = g k
  iseqv := ⟨fun _ => F.all fun _ => rfl, F.mono fun _ => Eq.symm,
    fun h k => F.mono (fun _ h => h.1.trans h.2) (F.and h k)⟩

/-- A representative of a class. -/
noncomputable def rep (q : Quotient (eqv U F)) : ℕ → U := (Quotient.exists_rep q).choose
theorem rep_eq (q : Quotient (eqv U F)) : Quotient.mk _ (rep F q) = q := (Quotient.exists_rep q).choose_spec

/-- Classes of choice functions with values in one standard sample. -/
abbrev Point := {q : Quotient (eqv U F) // ∃ i, F.big fun k => (L.S k).D i (rep F q k)}

variable {L F}
noncomputable def Point.at_ (x : L.Point F) : ℕ → U := rep F x.1

variable (L F)
def D (i : ℕ) (x : L.Point F) : Prop := F.big fun k => (L.S k).D i (x.at_ k)
def lt (x y : L.Point F) : Prop := F.big fun k => (L.S k).lt (x.at_ k) (y.at_ k)
def E (t x : L.Point F) : Prop := F.big fun k => (L.S k).E (t.at_ k) (x.at_ k)
variable {L F}

theorem point (f : ℕ → U) {i} (h : F.big fun k => (L.S k).D i (f k)) :
    ∃ x : L.Point F, F.big fun k => x.at_ k = f k := by
  have e : F.big fun k => rep F (Quotient.mk (eqv U F) f) k = f k :=
    Quotient.exact (rep_eq F (Quotient.mk (eqv U F) f))
  exact ⟨⟨_, i, F.mono (fun k h => by
    have := h.1; rw [← h.2] at this; exact this) (F.and h e)⟩, e⟩

theorem big_eq {x y : L.Point F} : (F.big fun k => x.at_ k = y.at_ k) ↔ x = y := by
  refine ⟨fun h => Subtype.ext ?_, fun h => h ▸ F.all fun _ => rfl⟩
  rw [← rep_eq F x.1, ← rep_eq F y.1]
  exact Quotient.sound (s := eqv U F) h

theorem big_ex {i} {P : ℕ → U → Prop} :
    (F.big fun k => ∃ x, (L.S k).D i x ∧ P k x) ↔ ∃ x, L.D F i x ∧ F.big fun k => P k (x.at_ k) := by
  constructor
  · intro h
    let f k := if h : ∃ x, (L.S k).D i x ∧ P k x then h.choose else (L.S k).p
    have hf : F.big fun k => (L.S k).D i (f k) ∧ P k (f k) := F.mono (fun k h => by
      have e : f k = h.choose := dite_eq_left h
      rw [e]; exact h.choose_spec) h
    obtain ⟨x, hx⟩ := point f (F.big_and.1 hf).1
    have := F.mono (fun k h => (by rw [h.2]; exact h.1 : (L.S k).D i (x.at_ k) ∧ P k (x.at_ k)))
      (F.and hf hx)
    exact ⟨x, F.big_and.1 this⟩
  · rintro ⟨x, a, b⟩
    exact F.mono (fun k h => ⟨x.at_ k, h⟩) (F.and a b)

theorem big_all {i} {P : ℕ → U → Prop} :
    (F.big fun k => ∀ x, (L.S k).D i x → P k x) ↔ ∀ x, L.D F i x → F.big fun k => P k (x.at_ k) := by
  constructor
  · exact fun h x hx => F.mono (fun k h => h.1 _ h.2) (F.and h hx)
  · intro h
    refine Classical.byContradiction fun n => ?_
    obtain ⟨x, hx, k⟩ := (big_ex (P := fun k x => ¬P k x)).1 (F.mono (fun k h => by
      obtain ⟨x, h⟩ := Classical.not_forall.mp h
      exact ⟨x, Classical.not_imp.mp h⟩) (F.big_not.2 n))
    exact F.big_not.1 k (h x hx)

theorem deep (i : Nat) : F.big fun k => i ≤ (L.S k).d :=
  F.mono (fun k h => Nat.le_trans h (L.long k)) (F.tail i)

/-- A table with standard values, given by visible tables on the stages. -/
def Repr (L : Stages U) (F : Ultra) (i : ℕ) (A : L.Point F → L.Point F → ℤ) (B : ℕ → U → U → ℤ) : Prop :=
  (F.big fun k => (L.S k).Vis i (B k)) ∧
    ∀ x y, L.D F i x → L.D F i y → F.big fun k => B k (x.at_ k) (y.at_ k) = A x y
variable (L F) in
def Vis (i : ℕ) (A : L.Point F → L.Point F → ℤ) : Prop := ∃ B, L.Repr F i A B

theorem mono {i} {x : L.Point F} (h : L.D F i x) : L.D F (i+1) x :=
  F.mono (fun k => (L.S k).mono) h
theorem mono2 {i} {x : L.Point F} (h : L.D F i x) : L.D F (i+2) x := mono (mono h)

/-- Relations defined pointwise from visible bits are visible. -/
theorem repr_bit {i} {R : ℕ → U → U → Prop} (h : F.big fun k => (L.S k).Vis i fun x y => bit (R k x y)) :
    L.Repr F i (fun x y => bit (F.big fun k => R k (x.at_ k) (y.at_ k))) fun k x y => bit (R k x y) := by
  refine ⟨h, fun x y _ _ => ?_⟩
  rcases bit_cases (F.big fun k => R k (x.at_ k) (y.at_ k)) with ⟨r, e⟩ | ⟨r, e⟩
  · dsimp only; rw [e]; exact F.mono (fun _ => bit_true) r
  · dsimp only; rw [e]; exact F.mono (fun _ => bit_false) (F.big_not.2 r)

theorem vis_bit {i} {R : ℕ → U → U → Prop}
    (h : F.big fun k => (L.S k).Vis i fun x y => bit (R k x y)) :
    L.Vis F i fun x y => bit (F.big fun k => R k (x.at_ k) (y.at_ k)) := ⟨_, repr_bit h⟩

/-- Faces are computed on the lists. -/
theorem face {j A B} (h : L.Repr F j A B) {a : L.Point F} (ha : L.D F j a) (x : L.Point F) :
    (L.D F j x ∧ ∀ z, L.D F j z → A z a ≤ A x a) ↔
      F.big fun k => (L.S k).toTables.Face j (B k) (a.at_ k) (x.at_ k) := by
  constructor
  · rintro ⟨hx, l⟩
    obtain ⟨m, hm, fm⟩ := (big_ex (L := L) (F := F) (i := j)
      (P := fun k m => ∀ z, (L.S k).D j z → B k z (a.at_ k) ≤ B k m (a.at_ k))).1
      (F.mono (fun k h => ((L.S k).exists_face h.1 h.2).imp fun m f => f) (F.and ha h.1))
    refine F.mono ?_ (F.and hx (F.and fm (F.and (h.2 x a hx ha) (h.2 m a hm ha))))
    rintro k ⟨hx, fm, e, e'⟩
    exact ⟨hx, fun z hz => by have := fm z hz; have := l m hm; omega⟩
  · intro f
    refine ⟨F.mono (fun _ h => h.1) f, fun z hz => F.const ?_⟩
    have hx : L.D F j x := F.mono (fun _ h => h.1) f
    refine F.mono ?_ (F.and hz (F.and f (F.and (h.2 x a hx ha) (h.2 z a hz ha))))
    rintro k ⟨hz, f, e, e'⟩
    have := f.2 _ hz; omega

theorem exists_first : ∃ p : L.Point F, F.big fun k => p.at_ k = (L.S k).p :=
  point _ (i := 0) (F.all fun k => (L.S k).p_mem)
theorem exists_upper : ∃ w : L.Point F, F.big fun k => w.at_ k = (L.S k).q :=
  point _ (i := 0) (F.all fun k => (L.S k).q_mem)

/-- Transfer of a request answered in the next sample. -/
theorem request {i} {P : ℕ → U → Prop}
    (h : F.big fun k => ∃ x, (L.S k).D i x ∧ P k x) :
    ∃ x, L.D F i x ∧ F.big fun k => P k (x.at_ k) := big_ex.1 h

/-- Rows for faces within the anchor. -/
theorem row {i A B a} (h : L.Repr F (i+2) A B) (ha : L.D F i a)
    (b : ∀ x, (L.D F (i+2) x ∧ ∀ z, L.D F (i+2) z → A z a ≤ A x a) → ¬L.lt F a x) :
    ∃ t, L.D F (i+1) t ∧
      ∀ x, L.D F (i+2) x → (L.E F t x ↔ (L.D F (i+2) x ∧ ∀ z, L.D F (i+2) z → A z a ≤ A x a)) := by
  have low : F.big fun k => ∀ x, (L.S k).D (i+2) x →
      (L.S k).toTables.Face (i+2) (B k) (a.at_ k) x → ¬(L.S k).lt (a.at_ k) x :=
    big_all.2 fun x _ => F.big_imp.2 fun f => F.big_not.2 (b x ((face h (mono2 ha) x).2 f))
  obtain ⟨t, ht, r⟩ := request (F.mp (F.and (deep (L := L) (i+2)) (F.and ha (F.and h.1 low)))
    fun k ⟨d, ha, v, low⟩ => (L.S k).row d ha v fun x hx => low x hx.1 hx)
  exact ⟨t, ht, fun x hx => (F.big_iff.1 (big_all.1 r x hx)).trans (face h (mono2 ha) x).symm⟩

theorem rows {s : ℕ} (six : ∀ k, (L.S k).Six s) {i A B a} (h : L.Repr F (i+2) A B) (ha : L.D F i a)
    (b : ∀ x, (L.D F (i+2) x ∧ ∀ z, L.D F (i+2) z → A z a ≤ A x a) → ∃ c, L.D F i c ∧ ¬L.lt F c x) :
    ∃ t, L.D F (i+1) t ∧ (∀ c, L.D F i c → L.lt F c t) ∧
      ∀ x, L.D F (i+2) x → (L.E F t x ↔ (L.D F (i+2) x ∧ ∀ z, L.D F (i+2) z → A z a ≤ A x a)) := by
  have low : F.big fun k => ∀ x, (L.S k).D (i+2) x →
      (L.S k).toTables.Face (i+2) (B k) (a.at_ k) x → ∃ c, (L.S k).D i c ∧ ¬(L.S k).lt c x :=
    big_all.2 fun x _ => F.big_imp.2 fun f => by
      obtain ⟨c, hc, l⟩ := b x ((face h (mono2 ha) x).2 f)
      exact big_ex.2 ⟨c, hc, F.big_not.2 l⟩
  obtain ⟨t, ht, r⟩ := request (F.mp (F.and (deep (L := L) (i+2)) (F.and ha (F.and h.1 low)))
    fun k ⟨d, ha, v, low⟩ => (six k).late d ha v fun x hx => low x hx.1 hx)
  obtain ⟨r1, r2⟩ := F.big_and.1 r
  exact ⟨t, ht, big_all.1 r1, fun x hx => (F.big_iff.1 (big_all.1 r2 x hx)).trans
    (face h (mono2 ha) x).symm⟩

theorem lt_irrefl (x : L.Point F) : ¬L.lt F x x := fun h => F.proper (F.mono (fun k => (L.S k).irrefl _) h)
theorem lt_trans {x y z : L.Point F} (h : L.lt F x y) (k : L.lt F y z) : L.lt F x z :=
  F.mono (fun k h => (L.S k).trans h.1 h.2) (F.and h k)
theorem lt_tri (x y : L.Point F) : L.lt F x y ∨ x = y ∨ L.lt F y x := by
  have := F.big_or.1 (F.all fun k => (L.S k).tri (x.at_ k) (y.at_ k))
  exact this.imp id fun h => (F.big_or.1 h).imp big_eq.1 id
theorem E_lt {t x : L.Point F} (h : L.E F t x) : L.lt F x t := F.mono (fun k h => (L.S k).E_lt h) h

variable (L F) in
noncomputable def p : L.Point F := exists_first.choose
variable (L F) in
noncomputable def q : L.Point F := exists_upper.choose
theorem p_spec : F.big fun k => (L.p F).at_ k = (L.S k).p := exists_first.choose_spec
theorem q_spec : F.big fun k => (L.q F).at_ k = (L.S k).q := exists_upper.choose_spec
theorem p_mem : L.D F 0 (L.p F) := F.mono (fun k h => by rw [h]; exact (L.S k).p_mem) p_spec
theorem q_mem : L.D F 0 (L.q F) := F.mono (fun k h => by rw [h]; exact (L.S k).q_mem) q_spec
theorem p_lt_q : L.lt F (L.p F) (L.q F) :=
  F.mono (fun k h => by rw [h.1, h.2]; exact (L.S k).p_lt_q) (F.and p_spec q_spec)
theorem p_le {i} {x : L.Point F} (hx : L.D F i x) : ¬L.lt F x (L.p F) :=
  F.big_not.1 (F.mono (fun k h => by rw [h.2]; exact (L.S k).p_le h.1) (F.and hx p_spec))

variable (L F) in
noncomputable def rule (n : ℕ) : Rule (L.Point F) where
  lt := L.lt F
  irrefl := lt_irrefl
  trans := lt_trans
  tri := lt_tri
  d := n
  D := L.D F
  mono := mono
  p := L.p F
  q := L.q F
  p_mem := p_mem
  q_mem := q_mem
  p_lt_q := p_lt_q
  p_le := p_le
  Vis := L.Vis F
  ext := fun e ⟨B, v, h⟩ => ⟨B, v, fun x y hx hy => e x y hx hy ▸ h x y hx hy⟩
  const {i} c _ := ⟨fun _ _ _ => c, F.mono (fun k h => (L.S k).const c h) (deep i), fun _ _ _ _ => F.all fun _ => rfl⟩
  add := fun ⟨B, v, h⟩ ⟨B', v', h'⟩ => ⟨fun k x y => B k x y + B' k x y,
    F.mono (fun k h => (L.S k).add h.1 h.2) (F.and v v'), fun x y hx hy =>
      F.mono (fun _ h => by dsimp only; rw [h.1, h.2]) (F.and (h x y hx hy) (h' x y hx hy))⟩
  smul := fun c ⟨B, v, h⟩ => ⟨fun k x y => c * B k x y, F.mono (fun k h => (L.S k).smul c h) v,
    fun x y hx hy => F.mono (fun _ h => by dsimp only; rw [h]) (h x y hx hy)⟩
  vis_lt {i} _ := vis_bit (F.mono (fun k h => (L.S k).vis_lt h) (deep i))
  vis_gt {i} _ := vis_bit (F.mono (fun k h => (L.S k).vis_gt h) (deep i))
  prod := by
    rintro i A A' S _ ⟨B, v, h⟩ ⟨B', v', h'⟩ sp
    let Q k (S : U → U → ℤ) := (L.S k).Vis i S ∧ ∀ x y, (L.S k).D i x → (L.S k).D i y →
      (∃ z, (L.S k).D (i+1) z ∧ S x y = B k x z + B' k z y) ∧
        ∀ z, (L.S k).D (i+1) z → S x y ≤ B k x z + B' k z y
    let P k := if q : ∃ S, Q k S then q.choose else fun _ _ => 0
    have hP : F.big fun k => Q k (P k) := F.mono (fun k h => by
      have q : ∃ S, Q k S := (L.S k).exists_prod h.1 h.2.1 h.2.2
      have e : P k = q.choose := dite_eq_left q
      rw [e]; exact q.choose_spec) (F.and (deep (i+1)) (F.and v v'))
    refine ⟨P, F.mono (fun _ h => h.1) hP, fun x y hx hy => ?_⟩
    obtain ⟨⟨z, hz, e⟩, l⟩ := sp x y hx hy
    obtain ⟨m, hm, em⟩ := big_ex.1 (F.mono (fun k h => (h.1.2 (x.at_ k) (y.at_ k) h.2.1 h.2.2).1) (F.and hP (F.and hx hy)))
    have := l m hm
    refine F.mono ?_ (F.and (F.and hP (F.and hx hy)) (F.and em (F.and hz (F.and (F.and (h x z (mono hx) hz) (h' z y hz (mono hy)))
      (F.and (h x m (mono hx) hm) (h' m y hm (mono hy)))))))
    rintro k ⟨⟨q, dx, dy⟩, em, hz, ⟨a, b⟩, c, d⟩
    have := (q.2 (x.at_ k) (y.at_ k) dx dy).2 _ hz
    omega
  E := L.E F
  E_lt := E_lt
  vis_E {i} _ := by
    have v := F.mono (fun k h => (L.S k).vis_E (i := i) h) (deep (L := L) (F := F) (i+5))
    exact ⟨vis_bit (F.mono (fun _ h => h.1) v), vis_bit (F.mono (fun _ h => h.2) v)⟩
  first := by
    rintro i A a _ ha ⟨⟨B, h⟩, _⟩ _
    obtain ⟨m, hm, r⟩ := request (F.mp (F.and (deep (L := L) (i+2)) (F.and ha h.1))
      fun k ⟨d, ha, v⟩ => (L.S k).first d ha v)
    obtain ⟨r1, r2⟩ := F.big_and.1 r
    exact ⟨m, hm, (face h (mono2 ha) m).2 r1, fun x hx => F.big_not.1 (F.mono (fun k h => h.1 _ h.2) (F.and r2 ((face h (mono2 ha) x).1 hx)))⟩
  row := by
    rintro i A a _ ha ⟨⟨B, h⟩, _⟩ _ b
    exact Stages.row h ha b

/-- Certificates pass to the lists. -/
theorem certificate {i j A B c} (h : L.Repr F (i+1) A B) (hc : L.D F (i+1) c)
    (cert : Certificate (L.lt F) (L.E F) (fun k => L.D F j k ∧ ¬L.lt F c k)
      (fun t => L.D F i t ∧ L.D F (i+1) t ∧ ∀ z, L.D F (i+1) z → A z c ≤ A t c)) :
    F.big fun k => Certificate (L.S k).lt (L.S k).E
      (fun x => (L.S k).D j x ∧ ¬(L.S k).lt (c.at_ k) x)
      (fun t => (L.S k).D i t ∧ (L.S k).toTables.Face (i+1) (B k) (c.at_ k) t) := by
  obtain ⟨z, y, zi, hz, hy, edge, split, h0, nest⟩ := cert
  have fc := face h hc
  have a1 : F.big fun k => ∀ i j, (z i).at_ k = (z j).at_ k → i = j :=
    F.big_fin.2 fun i => F.big_fin.2 fun j => F.big_imp.2 fun e =>
      F.all fun _ => zi i j (big_eq.1 e)
  have a2 : F.big fun k => ∀ i, (L.S k).D j ((z i).at_ k) ∧ ¬(L.S k).lt (c.at_ k) ((z i).at_ k) :=
    F.big_fin.2 fun i => F.and (hz i).1 (F.big_not.2 (hz i).2)
  have a3 := F.big_fin.2 fun i => F.and (hy i).1 ((fc _).1 (hy i).2)
  have a4 : F.big fun k => ∀ i, ∀ x, (L.S k).D j x → ¬(L.S k).lt (c.at_ k) x →
      ((L.S k).E ((y i).at_ k) x ↔ x = (z i).at_ k ∨ x = (z (i+1)).at_ k) :=
    F.big_fin.2 fun i => big_all.2 fun x hx => F.big_imp.2 fun l => F.big_iff.2 <|
      (edge i x ⟨hx, F.big_not.1 l⟩).trans
        ((or_congr big_eq.symm big_eq.symm).trans F.big_or.symm)
  have a5 : F.big fun k => ∀ t, (L.S k).D i t → (L.S k).toTables.Face (i+1) (B k) (c.at_ k) t →
      (∃ i, t = (y i).at_ k) ∨ ∀ i, ¬(L.S k).E t ((z i).at_ k) :=
    big_all.2 fun t ht => F.big_imp.2 fun f => F.big_or.2 <|
      (split t ⟨ht, (fc t).2 f⟩).imp (fun ⟨i, e⟩ => F.big_fin_ex.2 ⟨i, big_eq.2 e⟩)
        fun n => F.big_fin.2 fun i => F.big_not.2 (n i)
  have a6 : F.big fun k => ∀ t, (L.S k).D i t → ∀ t', (L.S k).D i t' →
      (L.S k).toTables.Face (i+1) (B k) (c.at_ k) t → (L.S k).toTables.Face (i+1) (B k) (c.at_ k) t' →
      (∀ i, ¬(L.S k).E t ((z i).at_ k)) → (∀ i, ¬(L.S k).E t' ((z i).at_ k)) → t ≠ t' →
      (∃ x, (L.S k).D j x ∧ ¬(L.S k).lt (c.at_ k) x ∧ ¬(L.S k).lt (h0.at_ k) x ∧ ¬((L.S k).E t x ↔ (L.S k).E t' x)) ∧
        ((∀ x, (L.S k).D j x → ¬(L.S k).lt (c.at_ k) x → ¬(L.S k).lt (h0.at_ k) x → (L.S k).E t x → (L.S k).E t' x) ∨
          ∀ x, (L.S k).D j x → ¬(L.S k).lt (c.at_ k) x → ¬(L.S k).lt (h0.at_ k) x → (L.S k).E t' x → (L.S k).E t x) := by
    refine big_all.2 fun t ht => big_all.2 fun t' ht' => F.big_imp.2 fun f => F.big_imp.2 fun f' =>
      F.big_imp.2 fun n => F.big_imp.2 fun n' => F.big_imp.2 fun ne => F.big_and.2 ?_
    obtain ⟨⟨x, ⟨hx, l⟩, l', d⟩, o⟩ := nest t t' ⟨ht, (fc t).2 f⟩ ⟨ht', (fc t').2 f'⟩
      (fun i => F.big_not.1 (F.big_fin.1 n i)) (fun i => F.big_not.1 (F.big_fin.1 n' i))
      fun e => F.big_not.1 ne (big_eq.2 e)
    refine ⟨big_ex.2 ⟨x, hx, F.and (F.big_not.2 l) (F.and (F.big_not.2 l')
      (F.big_not.2 fun e => d (F.big_iff.1 e)))⟩, F.big_or.2 (o.imp (fun o => ?_) fun o => ?_)⟩ <;>
    exact big_all.2 fun x hx => F.big_imp.2 fun l => F.big_imp.2 fun l' => F.big_imp.2
      (o x ⟨hx, F.big_not.1 l⟩ (F.big_not.1 l'))
  refine F.mono ?_ (F.and a1 (F.and a2 (F.and a3 (F.and a4 (F.and a5 a6)))))
  rintro k ⟨a1, a2, a3, a4, a5, a6⟩
  refine ⟨fun i => (z i).at_ k, fun i => (y i).at_ k, a1, a2, a3, fun i x hx => a4 i x hx.1 hx.2,
    fun t ht => a5 t ht.1 ht.2, h0.at_ k, fun t t' ht ht' n n' ne => ?_⟩
  obtain ⟨⟨x, hx, l, r⟩, o⟩ := a6 t ht.1 t' ht'.1 ht.2 ht'.2 n n' ne
  exact ⟨⟨x, ⟨hx, l⟩, r⟩, o.imp (fun o x hx => o x hx.1 hx.2) (fun o x hx => o x hx.1 hx.2)⟩

variable (L F) in
/-- The ultraproduct with its standard stages. -/
noncomputable def base : Chain (L.Point F) where
  at_ := L.rule F
  depth _ := rfl
  lt := L.lt F
  E := L.E F
  D := L.D F
  Vis := L.Vis F
  lt_eq _ := rfl
  E_eq _ := rfl
  D_eq _ := rfl
  Vis_eq _ := rfl
  cover x := x.2

theorem q_lim (x : L.Point F) (hx : L.lt F x (L.q F)) : ∃ y, L.lt F x y ∧ L.lt F y (L.q F) := by
  obtain ⟨i, hi⟩ := x.2
  have hi : L.D F i x := hi
  obtain ⟨y, _, h⟩ := request (L := L) (F := F) (i := i+1)
    (P := fun k y => (L.S k).lt (x.at_ k) y ∧ (L.S k).lt y (L.S k).q) (F.mono (fun k h => by
      obtain ⟨d, hi, hx, e⟩ := h
      rw [e] at hx; exact (L.S k).next (by omega) hi hx)
      (F.and (deep (L := L) (i+1)) (F.and hi (F.and hx q_spec))))
  exact ⟨y, F.mono (fun _ h => h.1) h, F.mono (fun k h => by rw [h.2]; exact h.1.2) (F.and h q_spec)⟩

theorem limit : ∃ w z, L.lt F z w ∧ ∀ x, L.lt F x w → ∃ y, L.lt F x y ∧ L.lt F y w :=
  ⟨L.q F, L.p F, p_lt_q, q_lim⟩

theorem tops (i : ℕ) : ∃ c, L.D F i c ∧ ∀ x, L.D F i x → ¬L.lt F c x := by
  obtain ⟨c, hc, h⟩ := request (L := L) (F := F) (F.all fun k => (L.S k).top i)
  exact ⟨c, hc, fun x hx => F.big_not.1 (F.mono (fun k h => h.1 _ h.2) (F.and h hx))⟩

theorem empties {s : ℕ} (six : ∀ k, (L.S k).Six s) (i : ℕ) : ∃ t, L.D F (i+1) t ∧
    (∀ c, L.D F i c → L.lt F c t) ∧ ∀ x, L.D F (i+2) x → ¬L.E F t x := by
  obtain ⟨t, ht, r⟩ := request (F.mono (fun k h => (six k).empty h) (deep (L := L) (F := F) (i+2)))
  obtain ⟨r1, r2⟩ := F.big_and.1 r
  exact ⟨t, ht, big_all.1 r1, fun x hx => F.big_not.1 (big_all.1 r2 x hx)⟩

/-- Transfer of clause (b). -/
theorem six {s : ℕ} (six : ∀ k, (L.S k).Six s) {i A B c} (hc : L.D F i c) (tc : ∀ x, L.D F i x → ¬L.lt F c x) (h : L.Repr F (i+2) A B)
    (ab : ∀ x, (L.D F (i+2) x ∧ ∀ z, L.D F (i+2) z → A z c ≤ A x c) → L.lt F c x)
    (cert : Certificate (L.lt F) (L.E F) (fun k => L.D F (i+2+s) k ∧ ¬L.lt F c k)
      (fun t => L.D F (i+1) t ∧ L.D F (i+2) t ∧ ∀ z, L.D F (i+2) z → A z c ≤ A t c)) (x : L.Point F)
    (hx : L.D F (i+2) x ∧ ∀ z, L.D F (i+2) z → A z c ≤ A x c) :
    ∃ g, L.D F (i+1) g ∧ ¬L.lt F g x := by
  have fc := face h (mono2 hc)
  have tc' : F.big fun k => ∀ x, (L.S k).D i x → ¬(L.S k).lt (c.at_ k) x :=
    big_all.2 fun x hx => F.big_not.2 (tc x hx)
  have ab' : F.big fun k => ∀ x, (L.S k).D (i+2) x →
      (L.S k).toTables.Face (i+2) (B k) (c.at_ k) x → (L.S k).lt (c.at_ k) x :=
    big_all.2 fun x _ => F.big_imp.2 fun f => ab x ((fc x).2 f)
  obtain ⟨g, hg, l⟩ := request (F.mp (F.and (deep (L := L) (i+2)) (F.and hc (F.and tc'
    (F.and h.1 (F.and ab' (F.and (certificate h (mono2 hc) cert) ((fc x).1 hx)))))))
    fun k ⟨d, hc, tc, v, ab, cert, f⟩ =>
      (six k).six d hc tc v (fun x hx => ab x hx.1 hx) cert _ f)
  exact ⟨g, hg, F.big_not.1 l⟩

variable (L F) in
/-- **Compactness for stages.** -/
noncomputable def chain {s : ℕ} (h : ∀ k, (L.S k).Six s) : ClauseChain (L.Point F) s where
  toChain := L.base F
  limit := limit
  top := tops
  late := fun ha ⟨⟨_, k⟩, _⟩ b => rows h k ha b
  empty := empties h
  six := fun hc tc ⟨⟨_, k⟩, _⟩ ab cert => Stages.six h hc tc k ab cert

variable (L F) in

/-- Compactness for the diameter-edge condition. -/
noncomputable def edgeChain {r s : ℕ} (hp : ∀ k, (L.S k).EdgeCert r s) : EdgeChain (L.Point F) r s where
  toChain := L.base F
  limit := limit
  edge := by
    rintro i A b hb ⟨⟨B, h⟩, _⟩ ⟨x, hx⟩ ⟨hYb, h0, lb, nest⟩
    have fc := face h (mono2 hb)
    have a1 : F.big fun k => ∀ t, (L.S k).D (i+r) t →
        (L.S k).toTables.Face (i+2) (B k) (b.at_ k) t → (L.S k).E t (b.at_ k) :=
      big_all.2 fun t ht => F.big_imp.2 fun f => hYb t ⟨ht, (fc t).2 f⟩
    have a2 : F.big fun k => ∀ t, (L.S k).D (i+r) t → ∀ t', (L.S k).D (i+r) t' →
        (L.S k).toTables.Face (i+2) (B k) (b.at_ k) t →
        (L.S k).toTables.Face (i+2) (B k) (b.at_ k) t' → t ≠ t' →
        (∃ x, (L.S k).D (i+r+1+s) x ∧ ¬(L.S k).lt (h0.at_ k) x ∧ ¬((L.S k).E t x ↔ (L.S k).E t' x)) ∧
          ((∀ x, (L.S k).D (i+r+1+s) x → ¬(L.S k).lt (h0.at_ k) x → (L.S k).E t x → (L.S k).E t' x) ∨
            ∀ x, (L.S k).D (i+r+1+s) x → ¬(L.S k).lt (h0.at_ k) x → (L.S k).E t' x → (L.S k).E t x) := by
      refine big_all.2 fun t ht => big_all.2 fun t' ht' => F.big_imp.2 fun f => F.big_imp.2 fun f' =>
        F.big_imp.2 fun ne => F.big_and.2 ?_
      obtain ⟨⟨x, hx, l, d⟩, o⟩ := nest t t' ⟨ht, (fc t).2 f⟩ ⟨ht', (fc t').2 f'⟩
        fun e => F.big_not.1 ne (big_eq.2 e)
      refine ⟨big_ex.2 ⟨x, hx, F.and (F.big_not.2 l) (F.big_not.2 fun e => d (F.big_iff.1 e))⟩,
        F.big_or.2 (o.imp (fun o => ?_) fun o => ?_)⟩ <;>
      exact big_all.2 fun x hx => F.big_imp.2 fun l => F.big_imp.2 (o x hx (F.big_not.1 l))
    obtain ⟨g, hg, l⟩ := request (F.mp (F.and (deep (L := L) (i+2)) (F.and hb (F.and h.1
        (F.and ((fc x).1 hx) (F.and a1 (F.and lb a2))))))
      fun k ⟨d, hb, v, f, a1, lb, a2⟩ => hp k d hb v ⟨_, f⟩ ⟨fun t ht => a1 t ht.1 ht.2, h0.at_ k, lb,
        fun t t' ht ht' ne => a2 t ht.1 t' ht'.1 ht.2 ht'.2 ne⟩)
    exact ⟨g, hg, fun x hx => F.mono (fun k h => h.1 _ h.2) (F.and l ((fc x).1 hx))⟩

end Stages
end Samples

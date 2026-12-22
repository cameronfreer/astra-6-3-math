import Rules
import Edges
import Sums

/-! The one-label rule inside a model of Peano arithmetic. Labels and table
entries are numbers of the model. A passing list gives integer tables with
standard values, which are all that the later argument uses. -/

open Classical

set_option linter.unusedSectionVars false

namespace Samples

/-- What an ultraproduct uses about one list, for any of the rules: integer
tables, first occurrence, and rows for faces within the anchor. -/
structure Stage (U : Type u) extends Incidence U where
  bounded : ∀ {i A}, Vis i A → ∃ L : ℕ, ∀ x y, D i x → D i y → -(L:ℤ) ≤ A x y ∧ A x y ≤ L
  first : ∀ {i A a}, i + 2 ≤ d → D i a → Vis (i+2) A →
    ∃ m, D (i+1) m ∧ toTables.Face (i+2) A a m ∧ ∀ x, toTables.Face (i+2) A a x → ¬lt x m
  row : ∀ {i A a}, i + 2 ≤ d → D i a → Vis (i+2) A →
    (∀ x, toTables.Face (i+2) A a x → ¬lt a x) →
    ∃ t, D (i+1) t ∧ ∀ x, D (i+2) x → (E t x ↔ toTables.Face (i+2) A a x)
  top : ∀ i, ∃ c, D i c ∧ ∀ x, D i x → ¬lt c x
  next : ∀ {i x}, i < d → D i x → lt x q → ∃ y, D (i+1) y ∧ lt x y ∧ lt y q

/-- The six-vertex clauses on integer tables. Clause (b) is needed only for
certified faces. -/
structure Stage.Six {U : Type u} (S : Stage U) (s : ℕ) : Prop where
  late : ∀ {i A a}, i + 2 ≤ S.d → S.D i a → S.Vis (i+2) A →
    (∀ x, S.toTables.Face (i+2) A a x → ∃ c, S.D i c ∧ ¬S.lt c x) →
    ∃ t, S.D (i+1) t ∧ (∀ c, S.D i c → S.lt c t) ∧
      ∀ x, S.D (i+2) x → (S.E t x ↔ S.toTables.Face (i+2) A a x)
  empty : ∀ {i}, i + 2 ≤ S.d → ∃ t, S.D (i+1) t ∧ (∀ c, S.D i c → S.lt c t) ∧ ∀ x, S.D (i+2) x → ¬S.E t x
  six : ∀ {i A c}, i + 2 ≤ S.d → S.D i c → (∀ x, S.D i x → ¬S.lt c x) → S.Vis (i+2) A →
    (∀ x, S.toTables.Face (i+2) A c x → S.lt c x) →
    Certificate S.lt S.E (fun k => S.D (i+2+s) k ∧ ¬S.lt c k) (fun t => S.D (i+1) t ∧ S.toTables.Face (i+2) A c t) →
    ∀ x, S.toTables.Face (i+2) A c x → ∃ g, S.D (i+1) g ∧ ¬S.lt g x

/-- The diameter-edge clause on integer tables, for faces with nested rows. -/
def Stage.EdgeCert {U : Type u} (S : Stage U) (r s : ℕ) : Prop := ∀ {i A b}, i + 2 ≤ S.d → S.D i b → S.Vis (i+2) A →
  (∃ x, S.toTables.Face (i+2) A b x) →
  Nested S.lt S.E (S.D (i+r+1+s)) (fun t => S.D (i+r) t ∧ S.toTables.Face (i+2) A b t) b →
  ∃ g, S.D (i+1) g ∧ ∀ x, S.toTables.Face (i+2) A b x → S.lt x g

variable {N : Type u} [CommSemiring N] [LinearOrder N] [IsStrictOrderedRing N]
  [CanonicallyOrderedAdd N]

/-- Sizes, upper labels and rows in `N`, for a list of standard length `d+1`.
The labels are `1, ..., 2 * n d`. The upper labels and rows are definable. Sample
`i` has as many upper labels as lower ones, by a definable bijection. -/
structure IList (N : Type u) [CommSemiring N] [LinearOrder N] [IsStrictOrderedRing N]
    [CanonicallyOrderedAdd N] (d : ℕ) where
  n : ℕ → N
  pos : 0 < n 0
  grow : ∀ {i}, i < d → n i < n (i+1)
  Up : ℕ → N → Prop
  up : ∀ {i x}, Up i x → n d < x ∧ x ≤ 2 * n d
  up_mono : ∀ {i x}, i < d → Up i x → Up (i+1) x
  up_first : Up 0 (n d + 1)
  def_up : ∀ i, D1 (Up i)
  size : ∀ i ≤ d, ∃ G : N → N → Prop, D2 G ∧ (∀ k x, G k x → (1 ≤ k ∧ k ≤ n i) ∧ Up i x) ∧
    (∀ k, 1 ≤ k → k ≤ n i → ∃ x, G k x) ∧ (∀ x, Up i x → ∃ k, G k x) ∧
    ∀ k x k' x', G k x → G k' x' → (k = k' ↔ x = x')
  E : N → N → Prop
  E_lt : ∀ {t x}, E t x → 1 ≤ x ∧ x < t
  def_E : D2 E

namespace IList
variable {d : ℕ} (C : IList N d)

/-- Sample `i`, or the last one if `i > d`. -/
def D (i : ℕ) (x : N) : Prop := (1 ≤ x ∧ x ≤ C.n (min i d)) ∨ C.Up (min i d) x

/-- The Gram matrix of the labels, with diagonal twice their number. -/
noncomputable def gram (x y : N) : N :=
  if x = y then 4 * C.n d else ibit N (¬(C.E y x ∨ C.E x y))

/-- Definable families of tables. -/
def DT (A : N → N → N → N) : Prop := Dfn fun e : Fin 4 → N => A (e 0) (e 1) (e 2) = e 3

/-- The nonnegative tables with values in `N` in the least spaces containing
constants, order and the Gram matrix, closed under linear operations and
min-plus products from the next sample. Sums of definable families may have any
number of terms in `N`, so linear combinations are those of the model. -/
inductive Tab (C : IList N d) : ℕ → (N → N → N) → Prop
  | ext {i A B} : (∀ x y, C.D i x → C.D i y → A x y = B x y) → Tab C i A → Tab C i B
  | const {i} (c : N) : i ≤ d → Tab C i fun _ _ => c
  | lt {i} : i ≤ d → Tab C i fun x y => ibit N (x < y)
  | gt {i} : i ≤ d → Tab C i fun x y => ibit N (y < x)
  | gram {i} : i ≤ d → Tab C i C.gram
  | add {i A B} : Tab C i A → Tab C i B → Tab C i fun x y => A x y + B x y
  | sub {i A B T} : Tab C i A → Tab C i B →
      (∀ x y, C.D i x → C.D i y → A x y = B x y + T x y) → Tab C i T
  | mul {i A} (c : N) : Tab C i A → Tab C i fun x y => c * A x y
  | div {i A} {c : N} : c ≠ 0 → Tab C i (fun x y => c * A x y) → Tab C i A
  | sum {i A T} (b : N) : i ≤ d → DT A → (∀ k < b, Tab C i (A k)) →
      (∀ x y, C.D i x → C.D i y → IsSum b (fun k => A k x y) (T x y)) → Tab C i T
  | prod {i A B T} : i < d → Tab C (i+1) A → Tab C (i+1) B →
      (∀ x y, C.D i x → C.D i y → (∃ z, C.D (i+1) z ∧ T x y = A x z + B z y) ∧
        ∀ z, C.D (i+1) z → T x y ≤ A x z + B z y) → Tab C i T

/-- The labels in sample `j` where column `a` of `A` is greatest. -/
def Face (j : ℕ) (A : N → N → N) (a x : N) : Prop := C.D j x ∧ ∀ z, C.D j z → A z a ≤ A x a

/-- Spaces allowed by the rule, given by their nonnegative members with values
in `N`. -/
structure Spaces (W : ℕ → (N → N → N) → Prop) : Prop where
  ext : ∀ {i A B}, (∀ x y, C.D i x → C.D i y → A x y = B x y) → W i A → W i B
  const : ∀ {i} (c : N), i ≤ d → W i fun _ _ => c
  lt : ∀ {i}, i ≤ d → W i fun x y => ibit N (x < y)
  gt : ∀ {i}, i ≤ d → W i fun x y => ibit N (y < x)
  gram : ∀ {i}, i ≤ d → W i C.gram
  add : ∀ {i A B}, W i A → W i B → W i fun x y => A x y + B x y
  sub : ∀ {i A B T}, W i A → W i B → (∀ x y, C.D i x → C.D i y → A x y = B x y + T x y) → W i T
  mul : ∀ {i A} (c : N), W i A → W i fun x y => c * A x y
  div : ∀ {i A} {c : N}, c ≠ 0 → W i (fun x y => c * A x y) → W i A
  sum : ∀ {i A T} (b : N), i ≤ d → DT A → (∀ k < b, W i (A k)) →
    (∀ x y, C.D i x → C.D i y → IsSum b (fun k => A k x y) (T x y)) → W i T
  prod : ∀ {i A B T}, i < d → W (i+1) A → W (i+1) B →
    (∀ x y, C.D i x → C.D i y → (∃ z, C.D (i+1) z ∧ T x y = A x z + B z y) ∧
      ∀ z, C.D (i+1) z → T x y ≤ A x z + B z y) → W i T

theorem spaces_tab : C.Spaces C.Tab :=
  ⟨.ext, .const, .lt, .gt, .gram, .add, .sub, .mul, .div, .sum, .prod⟩

variable {C} in
theorem Spaces.least {W : ℕ → (N → N → N) → Prop} (h : C.Spaces W) {i A} (t : C.Tab i A) : W i A := by
  induction t with
  | ext e _ a => exact h.ext e a
  | const c hi => exact h.const c hi
  | lt hi => exact h.lt hi
  | gt hi => exact h.gt hi
  | gram hi => exact h.gram hi
  | add _ _ a b => exact h.add a b
  | sub _ _ e a b => exact h.sub a b e
  | mul c _ a => exact h.mul c a
  | div c0 _ a => exact h.div c0 a
  | sum b hi dA _ e a => exact h.sum b hi dA a e
  | prod hi _ _ sp a b => exact h.prod hi a b sp

/-- **The tests of the one-label rule in `N`** for faces of tables in the spaces
`W`, with delay `s` in clause (b). -/
structure Tests (W : ℕ → (N → N → N) → Prop) (s : ℕ) : Prop where
  first : ∀ {i A a}, i + 2 ≤ d → C.D i a → W (i+2) A → (∃ x, C.Face (i+2) A a x) →
    ∃ m, C.D (i+1) m ∧ C.Face (i+2) A a m ∧ ∀ x, C.Face (i+2) A a x → m ≤ x
  row : ∀ {i A a}, i + 2 ≤ d → C.D i a → W (i+2) A →
    (∀ x, C.Face (i+2) A a x → ∃ c, C.D i c ∧ x ≤ c) →
    ∃ t, C.D (i+1) t ∧ (∀ c, C.D i c → c < t) ∧ ∀ x, C.D (i+2) x → (C.E t x ↔ C.Face (i+2) A a x)
  empty : ∀ {i}, i + 2 ≤ d →
    ∃ t, C.D (i+1) t ∧ (∀ c, C.D i c → c < t) ∧ ∀ x, C.D (i+2) x → ¬C.E t x
  six : ∀ {i A a}, i + 2 ≤ d → C.D i a → W (i+2) A →
    (∀ x, C.Face (i+2) A a x → ∀ c, C.D i c → c < x) →
    ISix (2 * C.n d + 1) C.E (fun k => C.D (i+2+s) k ∧ ∃ c, C.D i c ∧ k ≤ c)
      (fun t => C.D (i+1) t ∧ C.Face (i+2) A a t) →
    ∀ x, C.Face (i+2) A a x → ∃ g, C.D (i+1) g ∧ x ≤ g

/-- **The one-label rule in `N`**, with the least spaces. -/
abbrev Passes (s : ℕ) : Prop := C.Tests C.Tab s

/-- The rule asks for any spaces at all, as in the papers. -/
theorem passes_iff {s : ℕ} : C.Passes s ↔ ∃ W, C.Spaces W ∧ C.Tests W s :=
  ⟨fun h => ⟨_, C.spaces_tab, h⟩, fun ⟨_, sp, h⟩ =>
    ⟨fun hi ha t => h.first hi ha (sp.least t), fun hi ha t => h.row hi ha (sp.least t), h.empty,
      fun hi ha t => h.six hi ha (sp.least t)⟩⟩

variable {C}

theorem n_mono {i j} (h : i ≤ j) (hj : j ≤ d) : C.n i ≤ C.n j := by
  induction h with
  | refl => exact le_rfl
  | step h ih => exact (ih (by omega)).trans (C.grow (by omega)).le
theorem n_pos {i} (h : i ≤ d) : 0 < C.n i := C.pos.trans_le (n_mono (Nat.zero_le _) h)

theorem D_le {i x} (h : C.D i x) : x ≤ 2 * C.n d := by
  rcases h with h | h
  · have := n_mono (C := C) (Nat.min_le_right i d) le_rfl
    refine h.2.trans (this.trans ?_); rw [two_mul]; exact le_self_add
  · exact (C.up h).2
theorem D_pos [Peano N] {i x} (h : C.D i x) : 1 ≤ x := by
  rcases h with h | h
  · exact h.1
  · exact Peano.one_le.2 ((zero_le.trans_lt (C.up h).1).ne')
theorem D_mono {i x} (h : C.D i x) : C.D (i+1) x := by
  unfold D at *
  by_cases k : i < d
  · rw [min_eq_left k.le] at h; rw [min_eq_left k]
    exact h.imp (fun h => ⟨h.1, h.2.trans (C.grow k).le⟩) (C.up_mono k)
  · rw [min_eq_right (by omega)] at h ⊢; exact h
theorem def_D (i : ℕ) : D1 (C.D i) := by
  have := C.def_up (min i d)
  show Dfn fun e : Fin 1 → N => (1 ≤ e 0 ∧ e 0 ≤ C.n (min i d)) ∨ C.Up (min i d) (e 0)
  ar
theorem one_mem [Peano N] (i : ℕ) : C.D i 1 :=
  .inl ⟨le_rfl, Peano.one_le.2 (n_pos (Nat.min_le_right i d)).ne'⟩
theorem low {i x} (hi : i ≤ d) (h : 1 ≤ x) (k : x ≤ C.n i) : C.D i x :=
  .inl ⟨h, by rwa [min_eq_left hi]⟩
theorem low_iff {i x} (hi : i ≤ d) : C.D i x ∧ x ≤ C.n d ↔ 1 ≤ x ∧ x ≤ C.n i := by
  unfold D; rw [min_eq_left hi]
  exact ⟨fun ⟨h, l⟩ => h.elim id fun h => absurd (C.up h).1 (not_lt.2 l),
    fun h => ⟨.inl h, h.2.trans (n_mono hi le_rfl)⟩⟩

/-- An integer table on sample `i` with standard bounds and definable level
sets, equal to a table of the rule up to a constant. -/
def Std (C : IList N d) (i : ℕ) (A : N → N → ℤ) : Prop :=
  ∃ L : ℕ, (∀ x y, C.D i x → C.D i y → -(L:ℤ) ≤ A x y ∧ A x y ≤ L) ∧
    (∀ c : ℤ, D2 fun x y => (C.D i x ∧ C.D i y) ∧ A x y = c) ∧
    ∃ B, C.Tab i B ∧ ∀ x y, C.D i x → C.D i y → B x y = ((A x y + L).toNat : N)

/-- A definable set selected by one of finitely many integers. -/
theorem def_range {n} {P : ℤ → (Fin n → N) → Prop} (L : ℕ) (h : ∀ a, Dfn (P a)) :
    Dfn fun e => ∃ a : ℤ, (-(L:ℤ) ≤ a ∧ a ≤ L) ∧ P a e :=
  (Dfn.fin (P := fun j : Fin (2*L+1) => P ((j.val : ℤ) - L)) fun j => h _).iff fun e =>
    ⟨fun ⟨j, h⟩ => ⟨_, by have := j.2; omega, h⟩, fun ⟨a, b, h⟩ =>
      ⟨⟨(a+L).toNat, by omega⟩, by
        have : (((a+L).toNat : ℕ) : ℤ) - L = a := by omega
        dsimp only; rw [this]; exact h⟩⟩

theorem def_all {n} {P : N → (Fin n → N) → Prop} {i : ℕ}
    (h : Dfn fun e : Fin (n+1) → N => P (e 0) fun i => e i.succ) :
    Dfn fun e => ∀ z, C.D i z → P z e := by
  have := def_D (C := C) i
  exact .all (.imp (.of1 this (.var 0)) h)
theorem def_ex {n} {P : N → (Fin n → N) → Prop} {i : ℕ}
    (h : Dfn fun e : Fin (n+1) → N => P (e 0) fun i => e i.succ) :
    Dfn fun e => ∃ z, C.D i z ∧ P z e := by
  have := def_D (C := C) i
  exact .ex (.and (.of1 this (.var 0)) h)

namespace Std
variable {i : ℕ} {A B : N → N → ℤ}

theorem ext (e : ∀ x y, C.D i x → C.D i y → A x y = B x y) (h : C.Std i A) : C.Std i B := by
  obtain ⟨L, b, df, T, hT, eT⟩ := h
  refine ⟨L, fun x y hx hy => e x y hx hy ▸ b x y hx hy, fun c => (df c).iff fun x => ?_, T, hT,
    fun x y hx hy => e x y hx hy ▸ eT x y hx hy⟩
  exact and_congr_right fun h => by rw [e _ _ h.1 h.2]

theorem const (hi : i ≤ d) (c : ℤ) : C.Std i fun _ _ => c := by
  have := def_D (C := C) i
  refine ⟨c.natAbs, fun _ _ _ _ => by beta_reduce; omega, fun k => ?_, _, .const _ hi, fun _ _ _ _ => rfl⟩
  show Dfn _; ar

theorem add (h : C.Std i A) (k : C.Std i B) : C.Std i fun x y => A x y + B x y := by
  obtain ⟨L, b, df, T, hT, eT⟩ := h
  obtain ⟨L', b', df', T', hT', eT'⟩ := k
  refine ⟨L+L', fun x y hx hy => ?_, fun c => ?_, _, hT.add hT', fun x y hx hy => ?_⟩
  · have := b x y hx hy; have := b' x y hx hy; push_cast; omega
  · refine (def_range (P := fun a e => ((C.D i (e 0) ∧ C.D i (e 1)) ∧ A (e 0) (e 1) = a) ∧
      ((C.D i (e 0) ∧ C.D i (e 1)) ∧ B (e 0) (e 1) = c - a)) L fun a => (df a).and (df' (c-a))).iff fun e => ?_
    constructor
    · rintro ⟨a, _, ⟨h, e1⟩, _, e2⟩; exact ⟨h, by beta_reduce; omega⟩
    · rintro ⟨h, e⟩; beta_reduce at e; exact ⟨_, b _ _ h.1 h.2, ⟨h, rfl⟩, h, by omega⟩
  · have := b x y hx hy; have := b' x y hx hy
    dsimp only
    rw [eT x y hx hy, eT' x y hx hy, ← Nat.cast_add]; congr 1; omega

theorem neg (hi : i ≤ d) (h : C.Std i A) : C.Std i fun x y => -A x y := by
  obtain ⟨L, b, df, T, hT, eT⟩ := h
  refine ⟨L, fun x y hx hy => by have := b x y hx hy; beta_reduce; omega, fun c => (df (-c)).iff fun e =>
    and_congr_right fun _ => by beta_reduce; omega, fun x y => ((-A x y + L).toNat : N),
    .sub (.const ((2*L : ℕ) : N) hi) hT fun x y hx hy => ?_, fun _ _ _ _ => rfl⟩
  have := b x y hx hy
  rw [eT x y hx hy, ← Nat.cast_add]; congr 1; omega

theorem smul (hi : i ≤ d) (c : ℤ) (h : C.Std i A) : C.Std i fun x y => c * A x y := by
  have pos : ∀ (c : ℕ) {A}, C.Std i A → C.Std i fun x y => (c:ℤ) * A x y := by
    intro c A h
    induction c with
    | zero => exact (const hi 0).ext fun _ _ _ _ => by simp
    | succ c ih => exact (ih.add h).ext fun _ _ _ _ => by push_cast; ring
  rcases Int.eq_nat_or_neg c with ⟨n, rfl | rfl⟩
  · exact pos n h
  · exact ((pos n h).neg hi).ext fun _ _ _ _ => by ring

/-- Bits of definable relations with a table in the rule. -/
theorem of_bit {R : N → N → Prop} (hR : D2 R) (hi : i ≤ d)
    (h : C.Tab i fun x y => ibit N (R x y)) : C.Std i fun x y => bit (R x y) := by
  have := def_D (C := C) i
  refine ⟨1, fun x y _ _ => ?_, fun c => ?_, _, h.add (.const 1 hi), fun x y _ _ => ?_⟩
  · beta_reduce
    rcases bit_cases (R x y) with ⟨_, e⟩ | ⟨_, e⟩ <;> omega
  · have : Dfn fun e : Fin 2 → N => (C.D i (e 0) ∧ C.D i (e 1)) ∧
      ((R (e 0) (e 1) ∧ 1 = c) ∨ (¬R (e 0) (e 1) ∧ 0 = c)) := by ar
    exact this.iff fun e => and_congr_right fun _ => by
      rcases bit_cases (R (e 0) (e 1)) with ⟨r, k⟩ | ⟨r, k⟩ <;> beta_reduce <;> rw [k] <;> simp [r]
  · dsimp only
    rcases bit_cases (R x y) with ⟨r, k⟩ | ⟨r, k⟩ <;> rw [k] <;> simp [ibit, r, one_add_one_eq_two]

theorem lt (hi : i ≤ d) : C.Std i fun x y => bit (x < y) := of_bit (by show Dfn _; ar) hi (.lt hi)
theorem gt (hi : i ≤ d) : C.Std i fun x y => bit (y < x) := of_bit (by show Dfn _; ar) hi (.gt hi)

theorem matrix (hi : i ≤ d) : C.Std i fun x y => if x = y then 0 else bit (¬(C.E y x ∨ C.E x y)) := by
  have hE := C.def_E
  have eq : C.Tab i fun x y => ibit N (x = y) :=
    .sub (.const 1 hi) ((Tab.lt hi).add (.gt hi)) fun x y _ _ => by
      rcases lt_trichotomy x y with l | l | l
      · simp [ibit, l, l.ne, l.not_gt]
      · subst l; simp [ibit]
      · simp [ibit, l, l.ne', l.not_gt]
  have : C.Std i fun x y => bit (¬x = y ∧ ¬(C.E y x ∨ C.E x y)) :=
    of_bit (by show Dfn _; ar) hi (.sub (.gram hi) (.mul (4 * C.n d) eq) fun x y _ _ => by
      unfold gram ibit
      by_cases e : x = y <;> simp [e])
  refine this.ext fun x y _ _ => ?_
  by_cases e : x = y
  · rw [ite_eq_left e, bit_false fun h => h.1 e]
  · rw [ite_eq_right e]; exact congrArg bit (propext (and_iff_right e))

theorem prod {T : N → N → ℤ} (hi : i < d) (h : C.Std (i+1) A) (k : C.Std (i+1) B)
    (sp : ∀ x y, C.D i x → C.D i y → (∃ z, C.D (i+1) z ∧ T x y = A x z + B z y) ∧
      ∀ z, C.D (i+1) z → T x y ≤ A x z + B z y) : C.Std i T := by
  obtain ⟨L, b, df, P, hP, eP⟩ := h
  obtain ⟨L', b', df', P', hP', eP'⟩ := k
  have val : ∀ x y z, C.D i x → C.D i y → C.D (i+1) z →
      P x z + P' z y = ((A x z + B z y + (L + L' : ℕ)).toNat : N) := fun x y z hx hy hz => by
    have := b x z (D_mono hx) hz; have := b' z y hz (D_mono hy)
    rw [eP x z (D_mono hx) hz, eP' z y hz (D_mono hy), ← Nat.cast_add]; congr 1; push_cast; omega
  have bT : ∀ x y, C.D i x → C.D i y → -((L+L' : ℕ):ℤ) ≤ T x y ∧ T x y ≤ (L+L' : ℕ) := fun x y hx hy => by
    obtain ⟨⟨z, hz, e⟩, _⟩ := sp x y hx hy
    have := b x z (D_mono hx) hz; have := b' z y hz (D_mono hy); push_cast; omega
  refine ⟨L+L', bT, fun c => ?_, fun x y => ((T x y + (L+L' : ℕ)).toNat : N),
    .prod hi hP hP' fun x y hx hy => ?_, fun _ _ _ _ => rfl⟩
  · have dD := def_D (C := C) i
    -- the sum of the two entries at a turn `z` is at most `m`
    have le : ∀ m : ℤ, Dfn fun e : Fin 3 → N => ∃ a : ℤ, (-(L:ℤ) ≤ a ∧ a ≤ L) ∧ ∃ a' : ℤ, (-(L':ℤ) ≤ a' ∧ a' ≤ L') ∧
        ((((C.D (i+1) (e 1) ∧ C.D (i+1) (e 0)) ∧ A (e 1) (e 0) = a) ∧
          ((C.D (i+1) (e 0) ∧ C.D (i+1) (e 2)) ∧ B (e 0) (e 2) = a')) ∧ a + a' ≤ m) := fun m =>
      def_range L fun a => def_range L' fun a' =>
        ((Dfn.of2 (df a) (.var 1) (.var 0)).and (.of2 (df' a') (.var 0) (.var 2))).and (.const _)
    have low : ∀ m : ℤ, Dfn fun e : Fin 2 → N => ∃ z, C.D (i+1) z ∧ (C.D (i+1) (e 0) ∧ C.D (i+1) (e 1)) ∧
        A (e 0) z + B z (e 1) ≤ m := fun m => by
      refine (def_ex (C := C) (i := i+1) (P := fun z e => ∃ a : ℤ, (-(L:ℤ) ≤ a ∧ a ≤ L) ∧
        ∃ a' : ℤ, (-(L':ℤ) ≤ a' ∧ a' ≤ L') ∧ ((((C.D (i+1) (e 0) ∧ C.D (i+1) z) ∧ A (e 0) z = a) ∧
          ((C.D (i+1) z ∧ C.D (i+1) (e 1)) ∧ B z (e 1) = a')) ∧ a + a' ≤ m)) (le m)).iff fun e => exists_congr fun z => and_congr_right fun hz => ?_
      constructor
      · rintro ⟨a, _, a', _, ⟨⟨⟨h1, _⟩, e1⟩, ⟨⟨_, h2⟩, e2⟩⟩, l⟩
        exact ⟨⟨h1, h2⟩, by
          have e1 : A (e 0) z = a := e1
          have e2 : B z (e 1) = a' := e2
          omega⟩
      · rintro ⟨⟨h1, h2⟩, l⟩
        exact ⟨_, b _ _ h1 hz, _, b' _ _ hz h2, ⟨⟨⟨h1, hz⟩, rfl⟩, ⟨hz, h2⟩, rfl⟩, l⟩
    have : Dfn fun e : Fin 2 → N => C.D i (e 0) ∧ C.D i (e 1) := by ar
    refine (this.and ((low c).and (low (c-1)).not)).iff fun e => and_congr_right fun ⟨h0, h1⟩ => ?_
    obtain ⟨⟨z, hz, et⟩, l⟩ := sp _ _ h0 h1
    constructor
    · rintro ⟨⟨w, hw, _, lw⟩, n⟩
      have a1 := l w hw
      have a2 : ¬A (e 0) z + B z (e 1) ≤ c - 1 := fun k => n ⟨z, hz, ⟨D_mono h0, D_mono h1⟩, k⟩
      omega
    · rintro rfl
      exact ⟨⟨z, hz, ⟨D_mono h0, D_mono h1⟩, et.ge⟩, fun ⟨w, hw, _, lw⟩ => by have := l w hw; omega⟩
  · obtain ⟨⟨z, hz, e⟩, l⟩ := sp x y hx hy
    refine ⟨⟨z, hz, by rw [val x y z hx hy hz, e]⟩, fun w hw => ?_⟩
    rw [val x y w hx hy hw]; have := l w hw
    exact_mod_cast (by omega : (T x y + (L+L' : ℕ)).toNat ≤ (A x w + B w y + (L+L' : ℕ)).toNat)
end Std

/-- The rows with integer tables. -/
def incidence [Peano N] (C : IList N d) : Incidence N where
  lt := (· < ·)
  irrefl := lt_irrefl
  trans := lt_trans
  tri := lt_trichotomy
  d := d
  -- tables past the last sample are not used
  D := C.D
  mono := D_mono
  p := 1
  q := C.n d + 1
  p_mem := one_mem 0
  q_mem := .inr (by rw [Nat.zero_min]; exact C.up_first)
  p_lt_q := by have := n_pos (C := C) (le_refl d); simpa using this
  p_le h := not_lt.2 (D_pos h)
  Vis i A := i ≤ d ∧ C.Std i A
  ext e h := ⟨h.1, h.2.ext e⟩
  const c h := ⟨h, .const h c⟩
  add h k := ⟨h.1, h.2.add k.2⟩
  smul c h := ⟨h.1, h.2.smul h.1 c⟩
  vis_lt h := ⟨h, .lt h⟩
  vis_gt h := ⟨h, .gt h⟩
  prod h k l sp := ⟨by omega, .prod h k.2 l.2 sp⟩
  E := C.E
  E_lt h := (C.E_lt h).2
  diag := 0
  matrix h := ⟨h, (Std.matrix h).ext fun x y _ _ => by
    by_cases e : x = y <;> simp [e]⟩

/-- An integer table has the faces of a table of the rule. -/
theorem face_eq [Peano N] {i A a} (h : C.Std i A) (ha : C.D i a) :
    ∃ B, C.Tab i B ∧ C.incidence.Face i A a = C.Face i B a := by
  obtain ⟨L, b, _, B, hB, e⟩ := h
  refine ⟨B, hB, funext fun x => propext (and_congr_right fun hx => forall₂_congr fun z hz => ?_)⟩
  rw [e z a hz ha, e x a hx ha, Nat.cast_le]
  have := b z a hz ha; have := b x a hx ha
  show A z a ≤ A x a ↔ _
  omega

theorem def_face [Peano N] {i A a} (h : C.Std i A) (ha : C.D i a) :
    D1 (C.incidence.Face i A a) := by
  obtain ⟨L, b, df, _⟩ := h
  have dD := def_D (C := C) i
  have : Dfn fun e : Fin 1 → N => ∃ m : ℤ, (-(L:ℤ) ≤ m ∧ m ≤ L) ∧ (((C.D i (e 0) ∧ C.D i a) ∧ A (e 0) a = m) ∧
      ∀ z, C.D i z → ∃ m' : ℤ, (-(L:ℤ) ≤ m' ∧ m' ≤ L) ∧ (((C.D i z ∧ C.D i a) ∧ A z a = m') ∧ m' ≤ m)) :=
    def_range L fun m => (Dfn.of2 (df m) (.var 0) (.con a)).and
      (def_all (def_range L fun m' => (Dfn.of2 (df m') (.var 0) (.con a)).and (.const _)))
  refine this.iff fun e => ⟨?_, ?_⟩
  · rintro ⟨m, _, ⟨⟨h1, _⟩, e1⟩, k⟩
    refine ⟨h1, fun z hz => ?_⟩
    obtain ⟨m', _, ⟨_, e2⟩, l⟩ := k z hz
    show A z a ≤ A (e 0) a
    omega
  · rintro ⟨h1, k⟩
    exact ⟨_, b _ _ h1 ha, ⟨⟨h1, ha⟩, rfl⟩, fun z hz => ⟨_, b _ _ hz ha, ⟨⟨hz, ha⟩, rfl⟩, k z hz⟩⟩

/-- First occurrence, and rows for faces within the anchor. -/
structure Good [Peano N] (C : IList N d) : Prop where
  first : ∀ {i A a}, i + 2 ≤ d → C.D i a → C.Std (i+2) A →
    ∃ m, C.D (i+1) m ∧ C.incidence.Face (i+2) A a m ∧ ∀ x, C.incidence.Face (i+2) A a x → m ≤ x
  row : ∀ {i A a}, i + 2 ≤ d → C.D i a → C.Std (i+2) A →
    (∀ x, C.incidence.Face (i+2) A a x → x ≤ a) →
    ∃ t, C.D (i+1) t ∧ ∀ x, C.D (i+2) x → (C.E t x ↔ C.incidence.Face (i+2) A a x)

/-- A nonempty sample has a greatest label. -/
theorem exists_top [Peano N] (i : ℕ) : ∃ m, C.D i m ∧ ∀ x, C.D i x → x ≤ m :=
  Peano.greatest (def_D (C := C) i) ⟨1, one_mem i⟩ fun _ => D_le

/-- **Such a list gives a stage.** -/
def stage [Peano N] (h : C.Good) : Stage N where
  toIncidence := C.incidence
  bounded hA := let ⟨L, b, _⟩ := hA.2; ⟨L, b⟩
  first hi ha hA := let ⟨m, hm, f, l⟩ := h.first hi ha hA.2; ⟨m, hm, f, fun x hx => not_lt.2 (l x hx)⟩
  row hi ha hA b := h.row hi ha hA.2 fun x hx => not_lt.1 (b x hx)
  top i := let ⟨m, hm, l⟩ := exists_top (C := C) i; ⟨m, hm, fun x hx => not_lt.2 (l x hx)⟩
  next {i x} hi hx l := by
    have hi : i < d := hi
    have lx : x ≤ C.n d := Peano.lt_succ.1 l
    have k := ((low_iff (C := C) hi.le).1 ⟨hx, lx⟩).2
    have g := C.grow hi
    exact ⟨x+1, low hi (le_add_self) (Peano.succ_le (k.trans_lt g)), lt_add_one x,
      by show x + 1 < C.n d + 1; exact Peano.lt_succ.2 (Peano.succ_le ((k.trans_lt g).trans_le (n_mono hi le_rfl)))⟩

/-- A face is nonempty. -/
theorem exists_face [Peano N] {i A a} (hA : C.Std i A) (ha : C.D i a) : ∃ x, C.incidence.Face i A a x := by
  obtain ⟨L, b, _⟩ := hA
  obtain ⟨x, hx, l⟩ := exists_min (C.D i) (fun x => (L:ℤ) - A x a) ⟨1, one_mem _⟩ fun x hx => by
    have := b x a hx ha; omega
  exact ⟨x, hx, fun z hz => by have := l z hz; omega⟩

theorem Passes.good [Peano N] {s} (h : C.Passes s) : C.Good where
  first {i A a} hi ha hA := by
    have ha2 := D_mono (D_mono ha)
    obtain ⟨B, hB, e⟩ := face_eq hA ha2
    obtain ⟨x, f⟩ := exists_face hA ha2
    obtain ⟨m, hm, fm, lm⟩ := h.first hi ha hB ⟨x, e ▸ f⟩
    exact ⟨m, hm, e ▸ fm, fun x hx => lm x (e ▸ hx)⟩
  row {i A a} hi ha hA k := by
    obtain ⟨B, hB, e⟩ := face_eq hA (D_mono (D_mono ha))
    obtain ⟨t, ht, _, r⟩ := h.row hi ha hB fun x hx => ⟨a, ha, k x (e ▸ hx)⟩
    exact ⟨t, ht, fun x hx => (r x hx).trans (e ▸ Iff.rfl)⟩

theorem Passes.stage_six [Peano N] {s} (h : C.Passes s) : (stage h.good).Six s where
  late {i A a} hi ha hA k := by
    obtain ⟨B, hB, e⟩ := face_eq hA.2 (D_mono (D_mono ha))
    obtain ⟨t, ht, l, r⟩ := h.row hi ha hB fun x hx =>
      let ⟨c, hc, l⟩ := k x (e ▸ hx); ⟨c, hc, not_lt.1 l⟩
    exact ⟨t, ht, l, fun x hx => (r x hx).trans (e ▸ Iff.rfl)⟩
  empty hi := h.empty hi
  six {i A c} hi hc tc hA ab cert x hx := by
    have hc2 := D_mono (D_mono hc)
    obtain ⟨B, hB, e⟩ := face_eq hA.2 hc2
    have dF := def_face hA.2 hc2
    have dD := def_D (C := C)
    have k : (fun k => C.D (i+2+s) k ∧ ¬c < k) = fun k => C.D (i+2+s) k ∧ ∃ c, C.D i c ∧ k ≤ c :=
      funext fun k => propext (and_congr_right fun _ => ⟨fun l => ⟨c, hc, not_lt.1 l⟩,
        fun ⟨b, hb, l⟩ => not_lt.2 (l.trans (not_lt.1 (tc b hb)))⟩)
    have six := isix_of_certificate (b := 2 * C.n d + 1) C.def_E
      (K := fun k => C.D (i+2+s) k ∧ ¬c < k) (Y := fun t => C.D (i+1) t ∧ C.incidence.Face (i+2) A c t)
      (by have := dD (i+2+s); show Dfn _; ar) (by have := dD (i+1); show Dfn _; ar)
      (fun t ht => Peano.lt_succ.2 (D_le ht.1)) cert
    rw [k, e] at six
    obtain ⟨g, hg, l⟩ := h.six hi hc hB (fun x hx b hb => (not_lt.1 (tc b hb)).trans_lt (ab x (e ▸ hx))) six x (e ▸ hx)
    exact ⟨g, hg, not_lt.2 l⟩

end IList
end Samples

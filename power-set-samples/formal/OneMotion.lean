import Lists
import Motion

/-! Finite lists for the rule with one motion, in terms of squares of the Gram
table with the origin. After a few stages the origin can be removed, and an
ultraproduct of lists gives a `MotionChain`. -/

open Classical

namespace Samples

namespace Choice
variable {d : Nat} (C : Choice d)

/-- Sample `i` with the origin `0`. -/
def D0 (i x : Nat) : Prop := x = 0 ∨ C.D i x

/-- The Gram table of the simplex with one vertex at the origin. -/
noncomputable def gram (x y : Nat) : Int :=
  if x = 0 ∨ y = 0 then 0 else if x = y then (4 * C.n d : Nat) else bit (¬(C.E y x ∨ C.E x y))

/-- The integer tables in the least rational spaces closed under squares, on
samples with the origin. -/
inductive Sq (C : Choice d) : Nat → (Nat → Nat → Int) → Prop
  | ext {i A B} : (∀ x y, C.D0 i x → C.D0 i y → A x y = B x y) → Sq C i A → Sq C i B
  | const {i} (c : Int) : i ≤ d → Sq C i (fun _ _ => c)
  | lt {i} : i ≤ d → Sq C i (fun x y => bit (x < y))
  | gt {i} : i ≤ d → Sq C i (fun x y => bit (y < x))
  | gram {i} : i ≤ d → Sq C i C.gram
  | add {i A B} : Sq C i A → Sq C i B → Sq C i (fun x y => A x y + B x y)
  | smul {i A} (c : Int) : Sq C i A → Sq C i (fun x y => c * A x y)
  | div {i A} {c : Int} : c ≠ 0 → Sq C i (fun x y => c * A x y) → Sq C i A
  | sq {i A T} : i < d → Sq C (i+1) A →
      (∀ x y, C.D0 i x → C.D0 i y → (∃ z, C.D0 (i+1) z ∧ T x y = A x z + A z y) ∧
        ∀ z, C.D0 (i+1) z → T x y ≤ A x z + A z y) → Sq C i T

/-- The list passes the tests of the rule with one motion. -/
abbrev OneMotion (s : Nat) : Prop := C.Tests C.Sq s

variable {C}
namespace Sq

theorem depth {i A} (h : C.Sq i A) : i ≤ d := by
  induction h with
  | sq h _ _ _ => omega
  | _ => assumption

theorem flip {i A} (h : C.Sq i A) : C.Sq i (fun x y => A y x) := by
  induction h with
  | ext e _ ih => exact .ext (fun x y hx hy => e y x hy hx) ih
  | const c h => exact .const c h
  | lt h => exact .gt h
  | gt h => exact .lt h
  | gram h =>
    refine .ext (fun x y _ _ => ?_) (.gram h)
    unfold Choice.gram
    by_cases h0 : x = 0 ∨ y = 0
    · rw [ite_eq_left h0, ite_eq_left h0.symm]
    · rw [ite_eq_right h0, ite_eq_right fun h : y = 0 ∨ x = 0 => h0 h.symm]
      by_cases e : x = y
      · rw [ite_eq_left e, ite_eq_left e.symm]
      · rw [ite_eq_right e, ite_eq_right (Ne.symm e)]
        exact congrArg bit (propext (not_congr Or.comm))
  | add _ _ h k => exact .add h k
  | smul c _ h => exact .smul c h
  | div c _ h => exact .div c h
  | sq hi _ s h =>
    refine .sq hi h fun x y hx hy => ?_
    obtain ⟨⟨z, hz, e⟩, l⟩ := s y x hy hx
    exact ⟨⟨z, hz, by omega⟩, fun z hz => by have := l z hz; omega⟩

theorem sub {i A B} (h : C.Sq i A) (k : C.Sq i B) : C.Sq i (fun x y => A x y - B x y) :=
  .ext (fun _ _ _ _ => by omega) (h.add (k.smul (-1)))

theorem ne {i} (h : i ≤ d) : C.Sq i (fun x y => bit (¬x = y)) :=
  .ext (fun x y _ _ => by
    rcases Nat.lt_trichotomy x y with k | k | k
    · rw [bit_true k, bit_false (by omega), bit_true (by omega : ¬x = y)]; rfl
    · rw [bit_false (by omega), bit_false (by omega), bit_false (by omega : ¬¬x = y)]; rfl
    · rw [bit_true k, bit_false (by omega), bit_true (by omega : ¬x = y)]; rfl) ((Sq.lt h).add (.gt h))

theorem D0_mono {i x} (h : C.D0 i x) : C.D0 (i+1) x := h.imp id C.D_mono
theorem zero_mem (i : Nat) : C.D0 i 0 := .inl rfl

/-- Tables are bounded on labels. -/
theorem bounded (A : Nat → Nat → Int) : ∃ L : Int, 0 ≤ L ∧ ∀ {i x y}, C.D0 i x → C.D0 i y →
    -L ≤ A x y ∧ A x y ≤ L := by
  have row : ∀ (f : Nat → Int) N, ∃ L : Int, 0 ≤ L ∧ ∀ x, x < N → -L ≤ f x ∧ f x ≤ L := by
    intro f N
    induction N with
    | zero => exact ⟨0, by omega, fun _ h => by omega⟩
    | succ N ih =>
      obtain ⟨L, L0, h⟩ := ih
      refine ⟨L + ((f N).natAbs : Int), by omega, fun x hx => ?_⟩
      by_cases e : x = N
      · subst e; omega
      · have := h x (by omega); omega
  have k : ∀ x, ∃ L : Int, 0 ≤ L ∧ ∀ y, y < 2*C.n d + 1 → -L ≤ A x y ∧ A x y ≤ L := fun x => row _ _
  obtain ⟨L, L0, h⟩ := row (fun x => (k x).choose) (2*C.n d + 1)
  have le : ∀ {i x}, C.D0 i x → x < 2*C.n d + 1 := fun h => by
    rcases h with h | h
    · omega
    · have := C.D_le h; omega
  refine ⟨L, L0, fun {i x y} hx hy => ?_⟩
  have a := (h x (le hx)).2
  have b := (k x).choose_spec.2 y (le hy)
  omega

/-- Read a square off its least entries. -/
theorem read {i A T} (hi : i < d) (hA : C.Sq (i+1) A)
    (h : ∀ x y m, C.D0 i x → C.D0 i y → (∃ z, C.D0 (i+1) z ∧ m = A x z + A z y) →
      (∀ z, C.D0 (i+1) z → m ≤ A x z + A z y) → T x y = m) : C.Sq i T :=
  .sq hi hA fun x y hx hy => by
    obtain ⟨z, hz, l⟩ := exists_least (P := C.D0 (i+1)) (fun z => A x z + A z y) (2 * C.n d)
      (fun x h => by
        rcases h with h | h
        · omega
        · exact C.D_le h) ⟨0, zero_mem _⟩
    have e := h x y _ hx hy ⟨z, hz, rfl⟩ l
    exact ⟨⟨z, hz, e⟩, fun w hw => by have := l w hw; omega⟩

/-- A large off-diagonal cost forces the turn to an endpoint. -/
theorem ends {i A} (hi : i < d) (h : C.Sq (i+1) A) (k : C.Sq i A) :
    C.Sq i (fun x y => min (A x x) (A y y)) := by
  obtain ⟨L, L0, b⟩ := bounded (C := C) A
  have : C.Sq i (fun x y => min (A x x) (A y y) + (A x y + 4 * L * bit (¬x = y))) := by
    refine read hi (h.add ((ne hi).smul (4*L))) fun x y m hx hy ⟨z, hz, e⟩ l => ?_
    have hx := D0_mono hx
    have hy := D0_mono hy
    have b1 := b hx hx; have b2 := b hy hy; have b3 := b hx hy
    have b4 := b hx hz; have b5 := b hz hy
    have l1 := l x hx
    have l2 := l y hy
    rw [bit_false (p := ¬x = x) (by omega)] at l1
    rw [bit_false (p := ¬y = y) (by omega)] at l2
    by_cases exy : x = y
    · subst exy
      rw [bit_false (p := ¬x = x) (by omega)] at l2 ⊢
      by_cases ex : x = z
      · subst ex; rw [bit_false (p := ¬x = x) (by omega)] at e; omega
      · rw [bit_true ex, bit_true (Ne.symm ex)] at e; omega
    · rw [bit_true exy] at l1 l2 ⊢
      by_cases ex : x = z
      · subst ex; rw [bit_false (p := ¬x = x) (by omega), bit_true exy] at e; omega
      · by_cases ey : z = y
        · subst ey; rw [bit_false (p := ¬z = z) (by omega), bit_true exy] at e; omega
        · rw [bit_true ex, bit_true ey] at e; omega
  exact .ext (fun _ _ _ _ => by omega) (this.sub (k.add ((ne (by omega)).smul (4*L))))

/-- Both labels are positive. -/
theorem pos {i} (h : i < d) : C.Sq i (fun x y => bit (0 < x ∧ 0 < y)) := by
  have n0 : (0 : Int) < (4 * C.n d : Nat) := by
    have := C.pos; have := C.n_mono (Nat.zero_le d) (Nat.le_refl _); omega
  refine .div (c := (4 * C.n d : Nat)) (by omega) (.ext (fun x y _ _ => ?_) (ends h (.gram h) (.gram (by omega))))
  have g : ∀ x, C.gram x x = if x = 0 then 0 else ((4 * C.n d : Nat) : Int) := fun x => by
    unfold Choice.gram
    by_cases e : x = 0 <;> simp [e]
  rw [g, g]
  by_cases hx : x = 0 <;> by_cases hy : y = 0
  · rw [ite_eq_left hx, ite_eq_left hy, bit_false (by omega)]; omega
  · rw [ite_eq_left hx, ite_eq_right hy, bit_false (by omega)]; omega
  · rw [ite_eq_right hx, ite_eq_left hy, bit_false (by omega)]; omega
  · rw [ite_eq_right hx, ite_eq_right hy, bit_true (by omega)]; omega

/-- Both labels are the origin. -/
theorem orig {i} (h : i < d) : C.Sq i (fun x y => bit (x = 0 ∧ y = 0)) := by
  have n0 : (0 : Int) < (4 * C.n d : Nat) := by
    have := C.pos; have := C.n_mono (Nat.zero_le d) (Nat.le_refl _); omega
  have k := ends h ((Sq.gram (C := C) h).smul (-1)) ((Sq.gram (by omega : i ≤ d)).smul (-1))
  refine .div (c := (4 * C.n d : Nat)) (by omega) (.ext (fun x y _ _ => ?_)
    ((Sq.const (4 * C.n d : Nat) (by omega : i ≤ d)).add k))
  have g : ∀ x, C.gram x x = if x = 0 then 0 else ((4 * C.n d : Nat) : Int) := fun x => by
    unfold Choice.gram
    by_cases e : x = 0 <;> simp [e]
  rw [g, g]
  by_cases hx : x = 0 <;> by_cases hy : y = 0
  · rw [ite_eq_left hx, ite_eq_left hy, bit_true (by omega)]; omega
  · rw [ite_eq_left hx, ite_eq_right hy, bit_false (by omega)]; omega
  · rw [ite_eq_right hx, ite_eq_left hy, bit_false (by omega)]; omega
  · rw [ite_eq_right hx, ite_eq_right hy, bit_false (by omega)]; omega

/-- The number of labels that are the origin. -/
theorem side {i} (h : i < d) : C.Sq i (fun x y => bit (x = 0) + bit (y = 0)) :=
  .ext (fun x y _ _ => by
    by_cases hx : x = 0 <;> by_cases hy : y = 0
    · rw [bit_true hx, bit_true hy, bit_false (by omega), bit_true ⟨hx, hy⟩]; rfl
    · rw [bit_true hx, bit_false hy, bit_false (by omega), bit_false (by omega)]; rfl
    · rw [bit_false hx, bit_true hy, bit_false (by omega), bit_false (by omega)]; rfl
    · rw [bit_false hx, bit_false hy, bit_true (by omega), bit_false (by omega)]; rfl)
    (((Sq.const 1 (by omega)).sub (pos h)).add (orig h))

/-- Forcing the turn at the origin. -/
theorem cross {i A} (hi : i + 1 < d) (h : C.Sq (i+1) A) : C.Sq i (fun x y => A x 0 + A 0 y) := by
  obtain ⟨L, L0, b⟩ := bounded (C := C) A
  have : C.Sq i (fun x y => A x 0 + A 0 y - 4 * L * (bit (x = 0) + bit (y = 0) + 2)) := by
    refine read (by omega) (h.sub ((side hi).smul (4*L))) fun x y m hx hy ⟨z, hz, e⟩ l => ?_
    have b1 := b (D0_mono hx) (zero_mem _); have b2 := b (zero_mem _) (D0_mono hy)
    have b4 := b (D0_mono hx) hz; have b5 := b hz (D0_mono hy)
    have l0 := l 0 (zero_mem _)
    rw [bit_true (rfl : (0:Nat) = 0)] at l0
    by_cases z0 : z = 0
    · subst z0
      rw [bit_true (rfl : (0:Nat) = 0)] at e
      rcases bit_cases (x = 0) with ⟨_, f⟩ | ⟨_, f⟩ <;> rcases bit_cases (y = 0) with ⟨_, g⟩ | ⟨_, g⟩ <;>
        rw [f, g] at e ⊢ <;> omega
    · rw [bit_false z0] at e
      rcases bit_cases (x = 0) with ⟨_, f⟩ | ⟨_, f⟩ <;> rcases bit_cases (y = 0) with ⟨_, g⟩ | ⟨_, g⟩ <;>
        rw [f, g] at e l0 ⊢ <;> omega
  refine .ext (fun x y _ _ => ?_) (this.add (((side (by omega : i < d)).add (.const 2 (by omega))).smul (4*L)))
  omega

end Sq

/-- A table on positive labels, extended by zero. -/
def ext0 (A : Nat → Nat → Int) (x y : Nat) : Int := if x = 0 ∨ y = 0 then 0 else A x y
theorem ext0_pos {A : Nat → Nat → Int} {x y : Nat} (hx : 0 < x) (hy : 0 < y) : ext0 A x y = A x y :=
  ite_eq_right (by omega)
theorem ext0_left {A : Nat → Nat → Int} {y : Nat} : ext0 A 0 y = 0 := ite_eq_left (.inl rfl)
theorem ext0_right {A : Nat → Nat → Int} {x : Nat} : ext0 A x 0 = 0 := ite_eq_left (.inr rfl)

variable (C) in
/-- Tables on positive labels, visible when extended by zero. -/
def Pos (i : Nat) (A : Nat → Nat → Int) : Prop := C.Sq i (ext0 A)

namespace Pos

theorem of {i A B} (h : C.Sq i B) (e : ∀ x y, 0 < x → 0 < y → B x y = A x y)
    (l : ∀ y, B 0 y = 0) (r : ∀ x, B x 0 = 0) : C.Pos i A :=
  Sq.ext (fun x y _ _ => by
    by_cases hx : x = 0
    · subst hx; rw [l, ext0_left]
    · by_cases hy : y = 0
      · subst hy; rw [r, ext0_right]
      · rw [ext0_pos (by omega) (by omega), e x y (by omega) (by omega)]) h

theorem ext {i A B} (e : ∀ x y, C.D i x → C.D i y → A x y = B x y) (h : C.Pos i A) : C.Pos i B :=
  Sq.ext (fun x y hx hy => by
    unfold ext0
    by_cases k : x = 0 ∨ y = 0
    · rw [ite_eq_left k, ite_eq_left k]
    · rw [ite_eq_right k, ite_eq_right k]
      exact e x y (hx.resolve_left fun h => k (.inl h)) (hy.resolve_left fun h => k (.inr h))) h

theorem add {i A B} (h : C.Pos i A) (k : C.Pos i B) : C.Pos i (fun x y => A x y + B x y) :=
  of (Sq.add h k) (fun x y hx hy => by rw [ext0_pos hx hy, ext0_pos hx hy])
    (fun y => by rw [ext0_left, ext0_left]; rfl) fun x => by rw [ext0_right, ext0_right]; rfl
theorem smul {i A} (c : Int) (h : C.Pos i A) : C.Pos i (fun x y => c * A x y) :=
  of (Sq.smul c h) (fun x y hx hy => by rw [ext0_pos hx hy])
    (fun y => by rw [ext0_left, Int.mul_zero]) fun x => by rw [ext0_right, Int.mul_zero]
theorem sub {i A B} (h : C.Pos i A) (k : C.Pos i B) : C.Pos i (fun x y => A x y - B x y) :=
  ext (fun _ _ _ _ => by omega) (h.add (k.smul (-1)))
theorem flip {i A} (h : C.Pos i A) : C.Pos i (fun x y => A y x) :=
  of (Sq.flip h) (fun _ _ hx hy => ext0_pos hy hx) (fun _ => ext0_right) fun _ => ext0_left
theorem const {i} (c : Int) (h : i < d) : C.Pos i (fun _ _ => c) :=
  of ((Sq.pos h).smul c) (fun x y hx hy => by rw [bit_true ⟨hx, hy⟩, Int.mul_one])
    (fun y => by rw [bit_false (by omega), Int.mul_zero])
    fun x => by rw [bit_false (by omega), Int.mul_zero]

theorem lt {i} (h : i + 1 < d) : C.Pos i (fun x y => bit (x < y)) := by
  -- remove the order between the origin and the other labels
  have k := (Sq.cross (C := C) h (Sq.lt (by omega))).sub (Sq.pos (by omega : i < d))
  refine of ((Sq.lt (by omega : i ≤ d)).sub k) (fun x y hx hy => ?_) (fun y => ?_) fun x => ?_
  · rw [bit_false (by omega : ¬x < 0), bit_true hy, bit_true (p := 0 < x ∧ 0 < y) ⟨hx, hy⟩]; omega
  · rw [bit_false (by omega : ¬0 < 0), bit_false (by omega : ¬(0 < 0 ∧ 0 < y))]; omega
  · rw [bit_false (by omega : ¬x < 0), bit_false (by omega : ¬0 < 0),
      bit_false (by omega : ¬(0 < x ∧ 0 < 0))]; rfl

theorem eq {i} (h : i + 1 < d) : C.Pos i (fun x y => bit (x = y)) :=
  ext (fun x y _ _ => by
    rcases Nat.lt_trichotomy x y with k | k | k
    · rw [bit_true k, bit_false (by omega), bit_false (by omega)]; rfl
    · rw [bit_false (by omega), bit_false (by omega), bit_true k]; rfl
    · rw [bit_true k, bit_false (by omega), bit_false (by omega)]; rfl)
    (((const 1 (by omega)).sub (lt h)).sub (lt h).flip)

theorem inc {i} (h : i + 1 < d) : C.Pos i (fun x y => bit (¬x = y ∧ ¬(C.E x y ∨ C.E y x))) := by
  have g : C.Pos i C.gram := of (.gram (by omega)) (fun _ _ _ _ => rfl)
    (fun _ => ite_eq_left (.inl rfl)) fun _ => ite_eq_left (.inr rfl)
  refine ext (fun x y hx hy => ?_) (g.sub ((eq h).smul (4 * C.n d : Nat)))
  have := C.D_pos hx; have := C.D_pos hy
  unfold gram
  rw [ite_eq_right (by omega)]
  by_cases e : x = y
  · rw [ite_eq_left e, bit_true e, bit_false fun h => h.1 e]; omega
  · rw [ite_eq_right e, bit_false e, Int.mul_zero, Int.sub_zero]
    exact congrArg bit (propext ⟨fun h => ⟨e, fun k => h k.symm⟩, fun h k => h.2 k.symm⟩)

/-- The first label against the origin. This uses that samples grow. -/
theorem corner {i} (h : i + 2 < d) (grow : ∀ x, C.D i x → ∃ z, C.D (i+1) z ∧ x < z) :
    C.Sq i (fun x y => bit (x = 1 ∧ y = 0)) := by
  have hA : C.Pos (i+1) (fun x y => 1 - bit (y < x)) := (const 1 (by omega)).sub (lt (by omega)).flip
  refine Sq.read (by omega) (Sq.add hA ((Sq.orig (by omega)).smul 3)) fun x y m hx hy ⟨z, hz, e⟩ l => ?_
  have A0 : ∀ x y, 0 ≤ ext0 (fun x y => 1 - bit (y < x)) x y := fun x y => by
    unfold ext0
    by_cases k : x = 0 ∨ y = 0
    · rw [ite_eq_left k]; omega
    · rw [ite_eq_right k]; have := bit_range (y < x); dsimp only; omega
  have o := fun x y => bit_range (x = 0 ∧ y = 0)
  have p1 := A0 x z; have p2 := A0 z y; have p3 := o x z; have p4 := o z y
  by_cases x0 : x = 0
  · subst x0
    rw [bit_false (by omega)]
    by_cases y0 : y = 0
    · subst y0
      have := l 1 (.inr (C.one_mem _))
      rw [ext0_left, ext0_right, bit_false (by omega), bit_false (by omega)] at this
      omega
    · obtain ⟨w, hw, lw⟩ := grow y (hy.resolve_left y0)
      have := l w (.inr hw)
      rw [ext0_left, ext0_pos (by omega) (by omega), bit_true lw, bit_false (by omega),
        bit_false (by omega)] at this
      omega
  · by_cases y0 : y = 0
    · subst y0
      by_cases x1 : x = 1
      · subst x1
        rw [bit_true ⟨rfl, rfl⟩]
        have := l 1 (.inr (C.one_mem _))
        rw [ext0_right, ext0_pos (by omega) (by omega), bit_false (by omega : ¬1 < 1),
          bit_false (by omega), bit_false (by omega)] at this
        by_cases z0 : z = 0
        · subst z0; rw [bit_true (p := 0 = 0 ∧ 0 = 0) ⟨rfl, rfl⟩] at e; omega
        · rw [ext0_pos (by omega) (by omega), bit_false (by omega : ¬z < 1)] at e; omega
      · rw [bit_false (by omega)]
        have := l 1 (.inr (C.one_mem _))
        rw [ext0_right, ext0_pos (by omega) (by omega), bit_true (by omega : 1 < x),
          bit_false (by omega), bit_false (by omega)] at this
        omega
    · rw [bit_false (by omega)]
      have := l 0 (Sq.zero_mem _)
      rw [ext0_right, ext0_left, bit_false (by omega), bit_false (by omega)] at this
      omega
/-- The first label is visible as a row. -/
theorem first {i} (h : i + 3 < d) (grow : ∀ j ≤ i + 1, ∀ x, C.D j x → ∃ z, C.D (j+1) z ∧ x < z) :
    C.Pos i (fun x _ => bit (x = 1)) := by
  refine of ((Sq.cross (by omega) (corner (by omega) (grow (i+1) (by omega)))).sub
    (corner (by omega) (grow i (by omega)))) (fun x y hx hy => ?_) (fun y => ?_) fun x => ?_
  · rw [bit_false (p := 0 = 1 ∧ y = 0) (by omega), bit_false (p := x = 1 ∧ y = 0) (by omega)]
    rw [propext (and_iff_left rfl : x = 1 ∧ 0 = 0 ↔ x = 1)]; omega
  · rw [bit_false (p := 0 = 1 ∧ 0 = 0) (by omega), bit_false (p := 0 = 1 ∧ y = 0) (by omega)]; rfl
  · rw [bit_false (p := 0 = 1 ∧ 0 = 0) (by omega)]; omega

/-- The least entry of the square over positive turns. -/
theorem least_turn (A : Nat → Nat → Int) (i x y : Nat) :
    ∃ m, (∃ z, C.D (i+1) z ∧ m = A x z + A z y) ∧ ∀ z, C.D (i+1) z → m ≤ A x z + A z y := by
  obtain ⟨z, hz, l⟩ := exists_least (P := C.D (i+1)) (fun z => A x z + A z y) (2 * C.n d)
    (fun x h => C.D_le h) ⟨1, C.one_mem _⟩
  exact ⟨_, ⟨z, hz, rfl⟩, l⟩

/-- Turns at the origin truncate a square at any height. -/
theorem clip {i A} {m : Nat → Nat → Int} (h : i + 1 < d) (hA : C.Pos (i+1) A)
    (hm : ∀ x y, C.D i x → C.D i y → (∃ z, C.D (i+1) z ∧ m x y = A x z + A z y) ∧
      ∀ z, C.D (i+1) z → m x y ≤ A x z + A z y) (s : Int) :
    C.Pos i (fun x y => min s (m x y)) := by
  obtain ⟨L, L0, b⟩ := Sq.bounded (C := C) (ext0 A)
  let N : Int := 2 * (s.natAbs : Int) + 2 * L + 1
  have k : C.Sq i (fun x y => 2 * ext0 (fun x y => min s (m x y)) x y +
      (3*s - N) * (bit (x = 0) + bit (y = 0)) - 2 * s * bit (x = 0 ∧ y = 0)) := by
    refine Sq.read (by omega) (((Sq.smul 2 hA).add ((Sq.side h).smul s)).sub ((Sq.orig h).smul N))
      fun x y t hx hy ⟨z, hz, e⟩ l => ?_
    have hx' := Sq.D0_mono hx
    have hy' := Sq.D0_mono hy
    have b1 := b hx' hz; have b2 := b hz hy'
    have l0 := l 0 (Sq.zero_mem _)
    by_cases x0 : x = 0 <;> by_cases y0 : y = 0
    · subst x0; subst y0
      rw [ext0_left, bit_true (rfl : (0:Nat) = 0), bit_true (p := (0:Nat) = 0 ∧ (0:Nat) = 0) ⟨rfl, rfl⟩] at l0 ⊢
      by_cases z0 : z = 0
      · subst z0
        rw [ext0_left, bit_true (rfl : (0:Nat) = 0), bit_true (p := (0:Nat) = 0 ∧ (0:Nat) = 0) ⟨rfl, rfl⟩] at e
        dsimp only [N] at *; omega
      · rw [ext0_left, ext0_right, bit_true (rfl : (0:Nat) = 0), bit_false z0, bit_false (by omega),
          bit_false (by omega)] at e
        dsimp only [N] at *; omega
    · subst x0
      rw [ext0_left, ext0_left, bit_true (rfl : (0:Nat) = 0), bit_false y0, bit_true (p := (0:Nat) = 0 ∧ (0:Nat) = 0) ⟨rfl, rfl⟩,
        bit_false (by omega)] at l0
      rw [ext0_left, bit_true (rfl : (0:Nat) = 0), bit_false y0, bit_false (by omega)]
      by_cases z0 : z = 0
      · subst z0
        rw [ext0_left, ext0_left, bit_true (rfl : (0:Nat) = 0), bit_false y0,
          bit_true (p := (0:Nat) = 0 ∧ (0:Nat) = 0) ⟨rfl, rfl⟩, bit_false (by omega)] at e
        dsimp only [N] at *; omega
      · rw [ext0_left, bit_true (rfl : (0:Nat) = 0), bit_false z0, bit_false y0, bit_false (by omega),
          bit_false (by omega)] at e
        dsimp only [N] at *; omega
    · subst y0
      rw [ext0_right, ext0_right, bit_true (rfl : (0:Nat) = 0), bit_false x0, bit_true (p := (0:Nat) = 0 ∧ (0:Nat) = 0) ⟨rfl, rfl⟩,
        bit_false (by omega)] at l0
      rw [ext0_right, bit_true (rfl : (0:Nat) = 0), bit_false x0, bit_false (by omega)]
      by_cases z0 : z = 0
      · subst z0
        rw [ext0_right, ext0_right, bit_true (rfl : (0:Nat) = 0), bit_false x0,
          bit_true (p := (0:Nat) = 0 ∧ (0:Nat) = 0) ⟨rfl, rfl⟩, bit_false (by omega)] at e
        dsimp only [N] at *; omega
      · rw [ext0_right, bit_true (rfl : (0:Nat) = 0), bit_false z0, bit_false x0, bit_false (by omega),
          bit_false (by omega)] at e
        dsimp only [N] at *; omega
    · obtain ⟨⟨w, hw, f⟩, lm⟩ := hm x y (hx.resolve_left x0) (hy.resolve_left y0)
      have w0 := C.D_pos hw
      have lw := l w (.inr hw)
      rw [ext0_right, ext0_left, bit_true (rfl : (0:Nat) = 0), bit_false y0, bit_false x0,
        bit_false (by omega), bit_false (by omega)] at l0
      rw [ext0_pos (by omega) (by omega), ext0_pos (by omega) (by omega), bit_false (by omega : ¬w = 0),
        bit_false y0, bit_false x0, bit_false (by omega), bit_false (by omega)] at lw
      rw [ext0_pos (by omega) (by omega), bit_false x0, bit_false y0, bit_false (by omega)]
      by_cases z0 : z = 0
      · subst z0
        rw [ext0_right, ext0_left, bit_true (rfl : (0:Nat) = 0), bit_false y0, bit_false x0,
          bit_false (by omega), bit_false (by omega)] at e
        omega
      · have := lm z (hz.resolve_left z0)
        rw [ext0_pos (by omega) (by omega), ext0_pos (by omega) (by omega), bit_false z0,
          bit_false y0, bit_false x0, bit_false (by omega), bit_false (by omega)] at e
        omega
  refine .div (c := 2) (by omega) (.ext (fun x y _ _ => ?_) ((k.sub ((Sq.side (by omega)).smul (3*s-N))).add
    ((Sq.orig (by omega)).smul (2*s))))
  omega

/-- Any function of a square is visible one stage earlier. -/
theorem sq {i A} {m : Nat → Nat → Int} (h : i + 1 < d) (hA : C.Pos (i+1) A)
    (hm : ∀ x y, C.D i x → C.D i y → (∃ z, C.D (i+1) z ∧ m x y = A x z + A z y) ∧
      ∀ z, C.D (i+1) z → m x y ≤ A x z + A z y) (G : Int → Int) :
    C.Pos i (fun x y => G (m x y)) := by
  obtain ⟨L, L0, b⟩ := Sq.bounded (C := C) A
  have up : ∀ n : Nat, C.Pos i (fun x y => G (min (-(2*L) + n) (m x y))) := by
    intro n
    have lo : ∀ x y, C.D i x → C.D i y → -(2*L) ≤ m x y := fun x y hx hy => by
      obtain ⟨⟨z, hz, e⟩, _⟩ := hm x y hx hy
      have := b (.inr (C.D_mono hx)) (.inr hz); have := b (.inr hz) (.inr (C.D_mono hy)); omega
    induction n with
    | zero =>
      refine ext (fun x y hx hy => ?_) (const (G (-(2*L))) (by omega))
      have := lo x y hx hy
      show _ = G _
      congr 1; omega
    | succ n ih =>
      refine ext (fun x y _ _ => ?_) (ih.add (((clip h hA hm (-(2*L)+(n+1 : Nat))).sub
        (clip h hA hm (-(2*L)+n))).smul (G (-(2*L)+(n+1 : Nat)) - G (-(2*L)+n))))
      by_cases k : m x y ≤ -(2*L)+n
      · have e1 : min (-(2*L)+(n+1 : Nat)) (m x y) = m x y := by omega
        have e2 : min (-(2*L)+(n : Int)) (m x y) = m x y := by omega
        rw [e1, e2, Int.sub_self, Int.mul_zero, Int.add_zero]
      · have e1 : min (-(2*L)+(n+1 : Nat)) (m x y) = -(2*L)+(n+1 : Nat) := by omega
        have e2 : min (-(2*L)+(n : Int)) (m x y) = -(2*L)+n := by omega
        rw [e1, e2, show (-(2*L)+((n+1 : Nat) : Int)) - (-(2*L)+(n : Int)) = 1 by omega, Int.mul_one]
        omega
  refine ext (fun x y hx hy => ?_) (up (4*L).toNat)
  obtain ⟨⟨z, hz, e⟩, _⟩ := hm x y hx hy
  have := b (.inr (C.D_mono hx)) (.inr hz); have := b (.inr hz) (.inr (C.D_mono hy))
  congr 1; omega

end Pos

/-- The tests see only positive labels. -/
theorem Tests.pos {s} (h : C.OneMotion s) : C.Tests C.Pos s := by
  have e : ∀ {i j a} {A : Nat → Nat → Int}, C.D i a →
      C.tables.Face j A a = C.tables.Face j (ext0 A) a := by
    intro i j a A ha
    have a0 := C.D_pos ha
    refine funext fun x => propext (and_congr_right fun hx => forall_congr' fun z => ?_)
    refine ⟨fun k hz => ?_, fun k hz => ?_⟩
    · have := k hz; have := C.D_pos hz; have := C.D_pos hx
      rwa [ext0_pos (by omega) (by omega), ext0_pos (by omega) (by omega)]
    · have k := k hz; have := C.D_pos hz; have := C.D_pos hx
      rwa [ext0_pos (by omega) (by omega), ext0_pos (by omega) (by omega)] at k
  refine ⟨fun hi ha hA => ?_, fun hi ha hA => ?_, h.empty, fun hi ha hA => ?_⟩
  · rw [e ha]; exact h.first hi ha hA
  · rw [e ha]; exact h.row hi ha hA
  · rw [e ha]; exact h.six hi ha hA

theorem Tests.grow {W s} (h : C.Tests W s) {i} (hi : i + 2 ≤ d) (x : Nat) (hx : C.D i x) :
    ∃ z, C.D (i+1) z ∧ x < z :=
  let ⟨t, ht, l, _⟩ := h.empty hi
  ⟨t, ht, l x hx⟩

end Choice

namespace Lists
variable {L : Lists} {F : Ultra}

/-- Tables with standard values and a standard bound. -/
def SqVis (L : Lists) (F : Ultra) (i : Nat) (A : L.Point F → L.Point F → Int) : Prop :=
  ∃ B, L.Repr F (fun k => (L.C k).Pos) i A B ∧ ∃ K : Int, 0 ≤ K ∧
    F.big fun k => ∀ x, (L.C k).D i x → ∀ y, (L.C k).D i y → -K ≤ B k x y ∧ B k x y ≤ K

theorem sqVis_bit {i} {R : Nat → Nat → Nat → Prop}
    (h : F.big fun k => (L.C k).Pos i fun x y => bit (R k x y)) :
    L.SqVis F i fun x y => bit (F.big fun k => R k (x.at_ k) (y.at_ k)) :=
  ⟨_, repr_bit h, 1, by omega, F.all fun k x _ y _ => by have := bit_range (R k x y); omega⟩

variable (L F) in
/-- **Compactness for the rule with one motion.** -/
noncomputable def motionChain {s} (hp : ∀ k, (L.C k).OneMotion s) : MotionChain (L.Point F) s where
  lt := L.lt F
  irrefl := lt_irrefl
  trans := lt_trans
  tri := lt_tri
  D := L.D F
  mono1 := mono
  cover x := x.2
  p := L.p F
  q := L.q F
  p_mem := p_mem
  q_mem := q_mem
  p_lt_q := p_lt_q
  p_le x := x.2.elim fun _ h => p_le h
  E := L.E F
  E_lt := E_lt
  Vis := L.SqVis F
  ext := fun e ⟨B, h, k⟩ => ⟨B, ⟨h.1, fun x y hx hy => e x y hx hy ▸ h.2 x y hx hy⟩, k⟩
  bdd := fun ⟨B, h, K, K0, k⟩ => ⟨K, K0, fun x y hx hy => F.const (F.mono (fun _ h => by
    have := h.1 _ h.2.1 _ h.2.2.1; have := h.2.2.2; omega) (F.and k (F.and hx (F.and hy (h.2 x y hx hy)))))⟩
  flip := fun ⟨B, h, K, K0, k⟩ => ⟨fun k x y => B k y x, ⟨F.mono (fun _ => .flip) h.1,
    fun x y hx hy => h.2 y x hy hx⟩, K, K0, F.mono (fun _ h x hx y hy => h y hy x hx) k⟩
  const {i} c := ⟨fun _ _ _ => c, ⟨F.mono (fun k (h : i + 1 ≤ L.d k) => .const c (by omega)) (deep (i+1)),
    fun _ _ _ _ => F.all fun _ => rfl⟩, (c.natAbs : Int), by omega, F.all fun _ _ _ _ _ => by dsimp only; omega⟩
  add := fun ⟨B, h, K, K0, k⟩ ⟨B', h', K', K0', k'⟩ => ⟨fun k x y => B k x y + B' k x y,
    ⟨F.mono (fun _ h => .add h.1 h.2) (F.and h.1 h'.1), fun x y hx hy =>
      F.mono (fun _ h => by dsimp only; rw [h.1, h.2]) (F.and (h.2 x y hx hy) (h'.2 x y hx hy))⟩,
    K + K', by omega, F.mono (fun _ h x hx y hy => by
      have := h.1 x hx y hy; have := h.2 x hx y hy; dsimp only; omega) (F.and k k')⟩
  smul := fun c ⟨B, h, K, K0, k⟩ => by
    obtain ⟨M, M0, m⟩ := Squares.range_bound (fun a => c * a) K (2*K+1).toNat
    refine ⟨fun k x y => c * B k x y, ⟨F.mono (fun _ h => .smul c h) h.1, fun x y hx hy =>
      F.mono (fun _ h => by dsimp only; rw [h]) (h.2 x y hx hy)⟩, M, M0, F.mono (fun _ h x hx y hy => ?_) k⟩
    obtain ⟨n, hn, e⟩ := Squares.index (h x hx y hy)
    dsimp only; rw [e]; exact m n hn
  vis_lt {i} := sqVis_bit (F.mono (fun k (h : i + 2 ≤ L.d k) => .lt (by omega)) (deep (i+2)))
  vis_inc {i} := by
    have h := sqVis_bit (L := L) (F := F) (i := i) (F.mono (fun k (h : i + 2 ≤ L.d k) =>
      Choice.Pos.inc (C := L.C k) (i := i) (by omega)) (deep (i+2)))
    have e : ∀ x y : L.Point F, (F.big fun k => ¬x.at_ k = y.at_ k ∧
        ¬((L.C k).E (x.at_ k) (y.at_ k) ∨ (L.C k).E (y.at_ k) (x.at_ k))) ↔
        (¬x = y ∧ ¬(L.E F x y ∨ L.E F y x)) := fun x y =>
      F.big_and.trans (and_congr (F.big_not.trans (not_congr big_eq))
        (F.big_not.trans (not_congr F.big_or)))
    have e' := funext fun x => funext fun y => congrArg bit (propext (e x y))
    exact e' ▸ h
  vis_first {i} := by
    refine ⟨fun k x _ => bit (x = 1), ⟨F.mono (fun k (h : i + 4 ≤ L.d k) => .first (by omega) fun j hj x hx =>
      ((hp k).grow (by omega) x hx)) (deep (i+4)), fun x y _ _ => ?_⟩, 1, by omega,
      F.all fun k x _ y _ => by have := bit_range (x = 1); dsimp only; omega⟩
    rcases bit_cases (x = L.p F) with ⟨h, e⟩ | ⟨h, e⟩
    · dsimp only; rw [e]; subst h; exact F.mono (fun _ => bit_true) p_spec
    · dsimp only; rw [e]
      exact F.mono (fun k h => bit_false fun e => h.1 (e.trans h.2.symm))
        (F.and (F.big_not.2 fun k => h (big_eq.1 k)) p_spec)
  sq := by
    rintro i A T G ⟨B, h, K, K0, k⟩ sp
    let m k x y := (Choice.Pos.least_turn (C := L.C k) (B k) i x y).choose
    have hm : ∀ k x y, (∃ z, (L.C k).D (i+1) z ∧ m k x y = B k x z + B k z y) ∧
        ∀ z, (L.C k).D (i+1) z → m k x y ≤ B k x z + B k z y := fun k x y =>
      (Choice.Pos.least_turn (C := L.C k) (B k) i x y).choose_spec
    obtain ⟨M, M0, hM⟩ := Squares.range_bound G (2*K) (2*(2*K)+1).toNat
    refine ⟨fun k x y => G (m k x y), ⟨F.mono (fun k (h : i + 2 ≤ L.d k ∧ _) =>
      Choice.Pos.sq (C := L.C k) (by omega) h.2 (fun x y _ _ => hm k x y) G)
      (F.and (deep (i+2)) h.1), fun x y hx hy => ?_⟩, M, M0, F.mono (fun j h x hx y hy => ?_) k⟩
    · obtain ⟨t, ⟨z, hz, e⟩, l, f⟩ := sp x y hx hy
      obtain ⟨w, hw, ew⟩ := big_ex.1 (F.all fun k => (hm k (x.at_ k) (y.at_ k)).1)
      have lw := l w hw
      refine F.mono ?_ (F.and ew (F.and hz (F.and (F.and (h.2 x z (mono hx) hz) (h.2 z y hz (mono hy)))
        (F.and (h.2 x w (mono hx) hw) (h.2 w y hw (mono hy))))))
      rintro k ⟨ew, hz, ⟨a, b⟩, c, d⟩
      have := (hm k (x.at_ k) (y.at_ k)).2 _ hz
      dsimp only
      rw [f]; congr 1; omega
    · obtain ⟨⟨z, hz, e⟩, _⟩ := hm j x y
      have b1 := h x ((L.C j).D_mono hx) z hz
      have b2 := h z hz y ((L.C j).D_mono hy)
      obtain ⟨n, hn, e⟩ := Squares.index (L := 2*K) (a := m j x y) (by omega)
      dsimp only
      rw [e]; exact hM n hn
  first := by
    rintro i A a ha ⟨B, h, _⟩
    obtain ⟨m, hm, r⟩ := request (F.mp (F.and (deep (L := L) (i+2)) (F.and ha h.1))
      fun k ⟨d, ha, v⟩ => (hp k).pos.first d ha v ((L.C k).exists_face _ _ _))
    obtain ⟨r1, r2⟩ := F.big_and.1 r
    exact ⟨m, hm, ((face h (mono2 ha) m).2 r1).2, fun x hx fx => F.big_not.1 (F.mono (fun k h => by
      have := h.1 _ h.2; omega) (F.and r2 ((face h (mono2 ha) x).1 ⟨hx, fx⟩)))⟩
  row := by
    rintro i A a ha ⟨B, h, _⟩ b
    obtain ⟨t, ht, l, r⟩ := rows (W := fun k => (L.C k).Pos) (fun k => (hp k).pos) h ha
      fun x hx => ⟨a, ha, b x hx.1 hx.2⟩
    exact ⟨t, ht, l, fun x hx => (r x hx).trans (and_iff_right hx)⟩
  empty := empties (W := fun k => (L.C k).Pos) fun k => (hp k).pos
  limit := limit
  top := tops
  six := fun hc tc ⟨_, h, _⟩ ab cert =>
    six (W := fun k => (L.C k).Pos) (fun k => (hp k).pos) hc tc h ab cert

end Lists
end Samples

import Permissions
import PivotGraph

/-!
Nonempty finite networks. There is no observation of the symbols
except the two reachability tests of the permission table.
-/
namespace FiniteCopy.Permissions
open Graph
variable {α β : Type} {D : Table α} {E : Table β}

structure Network (α : Type) where
  last : Nat
  label : Nat → Nat → Option α

/-- A surviving letter must come from an old letter by a weak change. -/
def May (D : Table α) (u v : Option α) : Prop :=
  ∀ z, v = some z → ∃ y, u = some y ∧ Reach D y z

def CopyAt (D : Table α) (G F : Network α) (a : Nat) (r : α) : Prop :=
  ∀ x y, x < y → y ≤ F.last →
    let i := old a G.last x
    let j := old a G.last y
    (Local a G.last x y → May D (G.label i j) (F.label x y)) ∧
    (¬ Local a G.last x y →
      (∀ z, F.label x y = some z → Strict D r z) ∧
      May D (G.label i G.last) (F.label x y) ∧
      (j = a ∨ May D (G.label a j) (F.label x y)))

/-- The same positive digit specifies the number of extra copies for
all crossing pairs. Their replacement letters can be chosen separately. -/
inductive Step (D : Table α) (F G : Network α) : Nat → Prop
  | trim (size : F.last + 1 = G.last)
      (m : ∀ x y, x < y → y ≤ F.last → May D (G.label x y) (F.label x y)) :
      Step D F G 0
  | expand (a : Nat) (r : α) (lt : a < G.last) (pivot : G.label a G.last = some r)
      (v : Nat) (pos : 0 < v) (size : F.last + 1 = G.last + (G.last-a)*v)
      (m : CopyAt D G F a r) : Step D F G v

def Move (D : Table α) (F G : Network α) := ∃ v, Step D F G v

/-- Every entry can be mapped independently. -/
def Network.map (f : α → β) (G : Network α) : Network β :=
  ⟨G.last, fun i j => (G.label i j).map f⟩

structure Respects (D : Table α) (E : Table β) (f : α → β) : Prop where
  weak : ∀ ⦃x y⦄, Reach D x y → Reach E (f x) (f y)
  charged : ∀ ⦃x y⦄, Strict D x y → Strict E (f x) (f y)

variable {f : α → β} {F G : Network α} {v : Nat}

theorem pull {o : Option α} {b : β} (e : o.map f = some b) :
    ∃ z, o = some z ∧ f z = b := by
  cases o with
  | none => contradiction
  | some z => exact ⟨z, rfl, Option.some.inj e⟩

theorem May.map {u w : Option α} (p : May D u w) (r : Respects D E f) :
    May E (u.map f) (w.map f) := by
  intro b q
  obtain ⟨z, e, rfl⟩ := pull q
  obtain ⟨y, a, t⟩ := p z e
  exact ⟨f y, by rw [a]; rfl, r.weak t⟩

theorem Step.map (p : Step D F G v) (r : Respects D E f) :
    Step E (F.map f) (G.map f) v := by
  cases p with
  | trim size m => exact .trim size fun i j lt le => (m i j lt le).map r
  | expand a c lt pivot _ pos size m =>
    refine .expand a (f c) lt ?_ _ pos size ?_
    · change (G.label a G.last).map f = _
      rw [pivot]
      rfl
    intro x y xy yl
    have test := m x y xy yl
    refine ⟨fun loc => (test.1 loc).map r, fun loc => ?_⟩
    obtain ⟨req, src, dest⟩ := test.2 loc
    refine ⟨?_, src.map r, dest.imp_right (fun q => q.map r)⟩
    intro b q
    obtain ⟨z, e, rfl⟩ := pull (f := f) (o := F.label x y) q
    exact r.charged (req z e)

def line (h : Nat) : Table (Fin h) :=
  ⟨fun i j charged => charged = true ∧ j.val < i.val⟩

variable {h : Nat} {i j : Fin h}

theorem line_step (p : j.val < i.val) : Strict (line h) i j :=
  ⟨i, j, .stay _, ⟨rfl, p⟩, .stay _⟩

theorem line_reach (p : j.val ≤ i.val) : Reach (line h) i j := by
  rcases Nat.eq_or_lt_of_le p with e|lt
  · rw [Fin.ext e]
    exact .stay _
  exact (line_step lt).reach

theorem line_le (p : Reach (line h) i j) : j.val ≤ i.val := by
  induction p with
  | stay => exact Nat.le_refl _
  | step e _ ih => exact Nat.le_trans ih (Nat.le_of_lt e.2)

theorem line_lt (p : Strict (line h) i j) : j.val < i.val := by
  obtain ⟨_, _, a, e, b⟩ := p
  exact Nat.lt_of_le_of_lt (line_le b) (Nat.lt_of_lt_of_le e.2 (line_le a))

/-- If a is a highest letter, a map onto the line of that height has a
right inverse preserving every allowed step and digit. The top maps to a. -/
theorem retract (s : Scale D) (a : α) (high : ∀ x, s.weight x ≤ s.weight a) :
    ∃ q : α → Fin (s.weight a), ∃ u : Fin (s.weight a) → α,
      Respects D (line (s.weight a)) q ∧ Respects (line (s.weight a)) D u ∧
      (∀ i, q (u i) = i) ∧ (∀ i, i.val+1 = s.weight a → u i = a) := by
  obtain ⟨g, top, vals, edges⟩ := s.section_at a
  let q (x : α) : Fin (s.weight a) := ⟨s.weight x - 1, by
    have := s.pos x
    have := high x
    omega⟩
  let u := fun i : Fin (s.weight a) => g (i.val+1)
  refine ⟨q, u, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro x y p
    exact line_reach (Nat.sub_le_sub_right (s.weak p) 1)
  · intro x y p
    apply line_step
    have := s.strict p
    have := s.pos y
    dsimp only [q]
    omega
  · intro i j p
    rcases Nat.eq_or_lt_of_le (line_le p) with e|lt
    · rw [Fin.ext e]
      exact .stay _
    exact (edges _ _ (Nat.succ_pos _) (Nat.succ_lt_succ lt) i.isLt).reach
  · intro i j p
    exact edges _ _ (Nat.succ_pos _) (Nat.succ_lt_succ (line_lt p)) i.isLt
  · intro i
    apply Fin.ext
    dsimp only [q, u]
    rw [vals _ (Nat.succ_pos _) i.isLt]
    rfl
  intro i e
  unfold u
  rw [e, top]

theorem map_section {h : Nat} {q : α → Fin h} {u : Fin h → α}
    (ret : ∀ i, q (u i) = i) (A : Network (Fin h)) : (A.map u).map q = A := by
  cases A with
  | mk m L =>
    unfold Network.map
    congr
    funext i j
    change ((L i j).map u).map q = L i j
    cases L i j with
    | none => rfl
    | some z => exact congrArg some (ret z)

end FiniteCopy.Permissions

#print axioms FiniteCopy.Permissions.Step.map
#print axioms FiniteCopy.Permissions.retract
#print axioms FiniteCopy.Permissions.map_section

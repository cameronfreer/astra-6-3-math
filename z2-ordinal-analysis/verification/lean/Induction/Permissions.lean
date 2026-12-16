import Init

/-!
Finite alphabets with plain and marked transitions. Arbitrary loops of
plain transitions are allowed. A strict path traverses at least one
marked arc. This file is independent of the graph and matrix languages.
-/

namespace FiniteCopy.Permissions

structure Table (α : Type) where
  arc : α → α → Bool → Prop

variable {α β : Type} {D : Table α} {a b c : α}

/-- Zero or more transitions, ignoring marks. -/
inductive Reach (D : Table α) : α → α → Prop
  | stay (x : α) : Reach D x x
  | step {x y z : α} {m : Bool} (e : D.arc x y m) (p : Reach D y z) : Reach D x z

def Strict (D : Table α) (x y : α) : Prop :=
  ∃ u v, Reach D x u ∧ D.arc u v true ∧ Reach D v y

def SafeTable (D : Table α) := ∀ x, ¬ Strict D x x

theorem Reach.trans (p : Reach D a b) (q : Reach D b c) : Reach D a c := by
  induction p with
  | stay => exact q
  | step e _ ih => exact .step e (ih q)

theorem Strict.reach (p : Strict D a b) : Reach D a b := by
  obtain ⟨_, _, s, e, t⟩ := p
  exact s.trans (.step e t)

theorem Strict.left (p : Strict D b c) (q : Reach D a b) : Strict D a c := by
  obtain ⟨u, v, s, e, t⟩ := p
  exact ⟨u, v, q.trans s, e, t⟩

theorem Strict.right (p : Strict D a b) (q : Reach D b c) : Strict D a c := by
  obtain ⟨u, v, s, e, t⟩ := p
  exact ⟨u, v, s, e, t.trans q⟩

theorem Strict.trans (p : Strict D a b) (q : Strict D b c) : Strict D a c :=
  p.right q.reach

/-- A chain with k marked portions. -/
inductive Chain (D : Table α) : α → Nat → Prop
  | nil (x : α) : Chain D x 0
  | cons {x y : α} {k : Nat} (p : Strict D x y) (q : Chain D y k) : Chain D x (k+1)

variable {k : Nat}

theorem Chain.start (q : Chain D b k) (p : Reach D a b) : Chain D a k := by
  cases q with
  | nil => exact .nil a
  | cons e r => exact .cons (e.left p) r

/- First bound all chain lengths using the number of reachable entries
in an enumeration. Repetitions in the enumeration are harmless. -/
noncomputable section
open Classical

def count (D : Table α) (l : List α) (x : α) : Nat :=
  (l.filter fun y => decide (Reach D x y)).length

theorem count_cons (l : List α) (x y : α) :
    count D (y :: l) x = count D l x + if Reach D x y then 1 else 0 := by
  by_cases p : Reach D x y <;> simp only [count, List.filter_cons,
    p, decide_true, decide_false, Bool.false_eq_true, if_true, if_false, List.length_cons,
    Nat.add_zero]

theorem counts (l : List α) (ok : SafeTable D) (p : Strict D a b) :
    count D l b ≤ count D l a ∧ (a ∈ l → count D l b < count D l a) := by
  induction l with
  | nil => exact ⟨Nat.le_refl _, fun e => (List.not_mem_nil e).elim⟩
  | cons x l ih =>
    rw [count_cons, count_cons, List.mem_cons]
    have mono : Reach D b x → Reach D a x := p.reach.trans
    have no : ¬ Reach D b a := fun s => ok a (p.right s)
    have one : (if Reach D b x then 1 else 0) ≤ (if Reach D a x then 1 else 0) := by
      by_cases yes : Reach D b x
      · rw [if_pos yes, if_pos (mono yes)]
        exact Nat.le_refl _
      rw [if_neg yes]
      exact Nat.zero_le _
    refine ⟨Nat.add_le_add ih.1 one, ?_⟩
    rintro (eq|mem)
    · subst x
      rw [if_neg no, if_pos (Reach.stay a)]
      omega
    have := ih.2 mem
    omega

theorem Chain.bound (q : Chain D a k) (l : List α) (all : ∀ x, x ∈ l)
    (ok : SafeTable D) : k ≤ count D l a := by
  induction q with
  | nil => exact Nat.zero_le _
  | cons p _ ih => exact Nat.lt_of_le_of_lt ih ((counts l ok p).2 (all _))

theorem maximum (P : Nat → Prop) (b : Nat) (zero : P 0) :
    ∃ k, k ≤ b ∧ P k ∧ ∀ j, j ≤ b → P j → j ≤ k := by
  induction b with
  | zero => exact ⟨0, Nat.le_refl _, zero, fun _ h _ => h⟩
  | succ b ih =>
    by_cases h : P (b+1)
    · exact ⟨b+1, Nat.le_refl _, h, fun _ l _ => l⟩
    obtain ⟨k, l, q, m⟩ := ih
    refine ⟨k, Nat.le_succ_of_le l, q, fun j lt pj => m j ?_ pj⟩
    rcases Nat.eq_or_lt_of_le lt with rfl|s
    · contradiction
    omega

/-- The weight of a letter is one plus the maximum number of marked portions. -/
structure Scale (D : Table α) where
  weight : α → Nat
  pos : ∀ x, 0 < weight x
  realizes : ∀ x, Chain D x (weight x - 1)
  bounds : ∀ x i, Chain D x i → i < weight x

theorem scale_exists (l : List α) (all : ∀ x, x ∈ l) (ok : SafeTable D) :
    Nonempty (Scale D) := by
  have ex (x : α) := maximum (Chain D x) (count D l x) (.nil _)
  let v (x : α) := (ex x).choose
  exact ⟨⟨fun x => v x + 1, fun _ => Nat.succ_pos _,
    fun x => (ex x).choose_spec.2.1,
    fun x i t => Nat.lt_succ_of_le ((ex x).choose_spec.2.2 i (t.bound l all ok) t)⟩⟩

theorem Scale.weak (s : Scale D) (p : Reach D a b) :
    s.weight b ≤ s.weight a := by
  have := s.bounds _ _ ((s.realizes b).start p)
  omega

theorem Scale.strict (s : Scale D) (p : Strict D a b) :
    s.weight b < s.weight a := by
  have := s.bounds _ _ (.cons p (s.realizes b))
  omega

/-- Every letter, even away from a global longest chain, is the top of
a section of the weight map on the whole interval up to its weight. -/
theorem Scale.section_at (s : Scale D) (a : α) :
    ∃ f : Nat → α, f (s.weight a) = a ∧
      (∀ i, 0 < i → i ≤ s.weight a → s.weight (f i) = i) ∧
      (∀ i j, 0 < i → i < j → j ≤ s.weight a → Strict D (f j) (f i)) := by
  suffices ∀ n : Nat, ∀ b, s.weight b = n+1 →
      ∃ f : Nat → α, f (n+1) = b ∧
        (∀ i, 0 < i → i ≤ n+1 → s.weight (f i) = i) ∧
        (∀ i j, 0 < i → i < j → j ≤ n+1 → Strict D (f j) (f i)) by
    have pos := s.pos a
    have eq : s.weight a = s.weight a - 1 + 1 := by omega
    rw [eq]
    exact this _ a eq
  intro n
  induction n with
  | zero =>
    intro b eq
    exact ⟨fun _ => b, rfl, fun i pos le => by change s.weight b = i; omega,
           fun i j pos lt le => by omega⟩
  | succ n ih =>
    intro b eq
    have ch : Chain D b (n+1) := by
      have t := s.realizes b
      rw [eq] at t
      exact t
    cases ch with
    | @cons _ c _ p q =>
      have ec : s.weight c = n+1 := by
        have := s.strict p
        have := s.bounds _ _ q
        omega
      obtain ⟨g, top, vals, edges⟩ := ih c ec
      let f := fun i => if i = n+2 then b else g i
      refine ⟨f, if_pos rfl, ?_, ?_⟩
      · intro i pos le
        unfold f
        split
        · omega
        exact vals i pos (by omega)
      intro i j pos lt le
      unfold f
      rw [if_neg (show i ≠ n+2 by omega)]
      split
      · rcases Nat.eq_or_lt_of_le (show i ≤ n+1 by omega) with e|e
        · rw [e, top]
          exact p
        have r := edges i (n+1) pos e (Nat.le_refl _)
        rw [top] at r
        exact p.trans r
      exact edges i j pos lt (by omega)

end
end FiniteCopy.Permissions

#print axioms FiniteCopy.Permissions.scale_exists
#print axioms FiniteCopy.Permissions.Scale.section_at

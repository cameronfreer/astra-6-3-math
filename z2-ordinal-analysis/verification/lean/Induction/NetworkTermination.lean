import Networks
import FreeGraphs

/-!
The finite-table classification. The forward implication uses just
the arbitrary graph theorem, independently of matrix comparison and
the proof interpreter. The reverse implication uses a two-vertex loop.
-/

namespace FiniteCopy.Permissions
open Graph
variable {α : Type} {D : Table α} {s : Scale D} {F G : Network α} {v h : Nat}

def depth (s : Scale D) : Option α → Nat
  | none => 0
  | some z => s.weight z

def graph (s : Scale D) (G : Network α) : Graph :=
  ⟨G.last, fun j x y => decide (j ≤ depth s (G.label x y))⟩

theorem edge {j x y : Nat} :
    (graph s G).Edge j x y ↔ x < y ∧ y ≤ G.last ∧ j ≤ depth s (G.label x y) := by
  simp only [graph, Edge, decide_eq_true_eq]

theorem ordered (s : Scale D) (G : Network α) : (graph s G).Ordered :=
  fun _ _ lt le => edge.mpr ⟨lt, le, Nat.zero_le _⟩

theorem letter_bound (s : Scale D) (l : List α) :
    ∃ k : Nat, ∀ a ∈ l, s.weight a ≤ k := by
  induction l with
  | nil => exact ⟨0, fun _ e => (List.not_mem_nil e).elim⟩
  | cons a l ih =>
    obtain ⟨k, m⟩ := ih
    refine ⟨max (s.weight a) k, ?_⟩
    intro b p
    rcases List.mem_cons.mp p with rfl|e
    · exact Nat.le_max_left _ _
    exact Nat.le_trans (m b e) (Nat.le_max_right _ _)

theorem height (s : Scale D) (G : Network α) (bound : ∀ a, s.weight a ≤ h) :
    (graph s G).Height h := by
  intro j x y e
  apply Nat.le_trans (edge.mp e).2.2
  cases G.label x y with
  | none => exact Nat.zero_le _
  | some z => exact bound z

theorem May.le (s : Scale D) {a b : Option α} (p : May D a b) :
    depth s b ≤ depth s a := by
  cases b with
  | none => exact Nat.zero_le _
  | some y =>
    obtain ⟨x, eq, t⟩ := p y rfl
    rw [eq]
    exact s.weak t

theorem charged_lt (s : Scale D) {a : α} {b : Option α}
    (p : ∀ z, b = some z → Strict D a z) : depth s b < s.weight a := by
  cases b with
  | none => exact s.pos _
  | some z => exact s.strict (p z rfl)

theorem Step.project (p : Step D F G v) (s : Scale D) :
    FreeGraphs.Move 0 (graph s F) (graph s G) := by
  cases p with
  | trim size m =>
    refine .trim (show F.last < G.last from size ▸ Nat.lt_succ_self _) ⟨ordered s F, ?_⟩
    intro j x y e
    obtain ⟨xy, yl, b⟩ := edge.mp e
    exact edge.mpr ⟨xy, by omega, Nat.le_trans b ((m x y xy yl).le s)⟩
  | expand a r lt pivot _ _ _ m =>
    have pa : (graph s G).Edge (s.weight r) a (graph s G).last := by
      refine edge.mpr ⟨lt, Nat.le_refl _, ?_⟩
      change s.weight r ≤ depth s (G.label a G.last)
      rw [pivot]
      exact Nat.le_refl _
    refine .expand a (s.weight r) (s.pos r) pa ⟨ordered s F, ?_⟩
    intro j x y e
    obtain ⟨xy, yl, b⟩ := edge.mp e
    have test := m x y xy yl
    by_cases loc : Local a G.last x y
    · refine (copy_local (G := graph s G) loc).mpr ⟨xy, yl, ?_⟩
      exact edge.mpr ⟨loc.old_lt lt xy, Nat.le_of_lt (old_lt lt _),
        Nat.le_trans b ((test.1 loc).le s)⟩
    obtain ⟨req, src, dest⟩ := test.2 loc
    refine (copy_cross (G := graph s G) loc).mpr
      ⟨xy, yl, Nat.lt_of_le_of_lt b (charged_lt s req),
       edge.mpr ⟨old_lt lt _, Nat.le_refl _, Nat.le_trans b (src.le s)⟩, ?_⟩
    rcases Nat.eq_or_lt_of_le (old_ge (outside_right loc xy) G.last) with eq|less
    · exact Or.inl eq.symm
    exact Or.inr (edge.mpr ⟨less, Nat.le_of_lt (old_lt lt _),
      Nat.le_trans b ((dest.resolve_left (Nat.ne_of_gt less)).le s)⟩)

theorem access (s : Scale D) (acc : Acc (FreeGraphs.Move 0) (graph s G)) :
    Acc (Move D) G := by
  suffices ∀ A, Acc (FreeGraphs.Move 0) A → ∀ X, graph s X = A → Acc (Move D) X
    from this _ acc G rfl
  intro A ha
  induction ha with
  | intro _ _ ih =>
    intro X eq
    refine .intro _ ?_
    rintro Y ⟨_, p⟩
    exact ih _ (eq ▸ p.project s) Y rfl

def two (a : α) : Network α := ⟨1, fun _ _ => some a⟩

theorem repeat_one (a : α) (cycle : Strict D a a) : Step D (two a) (two a) 1 := by
  refine .expand 0 a (Nat.zero_lt_succ _) rfl 1 (Nat.zero_lt_succ _) rfl ?_
  have stay : May D (some a) (some a) := by
    intro b e
    exact ⟨a, rfl, (Option.some.inj e) ▸ Reach.stay _⟩
  intro x y xy yl
  refine ⟨fun _ => stay, fun _ => ⟨?_, stay, Or.inr stay⟩⟩
  intro z e
  have same : a = z := Option.some.inj e
  subst z
  exact cycle

/-- No finiteness assumption on walks and no acyclicity requirement
for unmarked arcs. The alphabet itself is supplied by a finite list. -/
theorem classification (D : Table α) (l : List α) (all : ∀ a, a ∈ l) :
    WellFounded (Move D) ↔ ∀ a, ¬ Strict D a a := by
  constructor
  · intro wf a cycle
    have ne (G : Network α) (acc : Acc (Move D) G) : ¬ Move D G G := by
      induction acc with
      | intro X _ ih => exact fun e => ih X e e
    exact ne _ (wf.apply (two a)) ⟨1, repeat_one a cycle⟩
  intro ok
  obtain ⟨s⟩ := scale_exists l all ok
  obtain ⟨k, b⟩ := letter_bound s l
  exact ⟨fun G => access s (FreeGraphs.arbitrary_graph (ordered s G)
    (height s G (h := k) (fun a => b a (all a))))⟩

end FiniteCopy.Permissions

#print axioms FiniteCopy.Permissions.Step.project
#print axioms FiniteCopy.Permissions.repeat_one
#print axioms FiniteCopy.Permissions.classification

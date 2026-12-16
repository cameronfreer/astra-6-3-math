import PivotGreedy

/-!
Finite width and quantifier-free induction on generated BM4 matrices
for Appendix C. All comparisons concern the actual generated order.
The statements here are mathematical equivalences. Derivability in PRA
is addressed in the manuscript. No well-foundedness premise is needed.
-/

namespace FiniteCopy.CopyInduction
open Matrix YesMetaZFC.BMS

/-- The exact run in the manuscript, with the empty matrix absorbing. -/
def run (h x j : Nat) : BMSArray := play (seed h) (linear x j)

/-- A bounded, executable test. Its negation is the induction predicate. -/
def marked (h x : Nat) (M : BMSArray) : Bool :=
  decide (1 ≤ h) && (List.range (M.length + 1)).any fun j =>
    decide (run h x j ≠ []) && decide (run h x j = M)

/-- Strict segment below the next seed in the generated order. -/
def cut (h : Nat) (M : BMSArray) : Prop := Matrix.Earlier M (seed (h+1))

/-- An induction instance for a predicate with its parameters already fixed. -/
def inductionOn (I P : BMSArray → Prop) : Prop :=
  (∀ M, I M → (∀ N, I N → Matrix.Earlier N M → P N) → P M) →
    ∀ M, I M → P M

variable {M N : BMSArray} {h x t i j : Nat}

theorem marked_iff : marked h x M = true ↔
    1 ≤ h ∧ ∃ j, j ≤ M.length ∧ run h x j ≠ [] ∧ run h x j = M := by
  simp only [marked, Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true,
    List.mem_range, Nat.lt_succ_iff]

theorem step (h x j : Nat) :
    run h x (j+1) = expand (run h x j) (x+j) := by
  unfold run
  rw [linear_snoc, play_append]
  rfl

theorem generated (h x j : Nat) : Matrix.Generated (run h x j) := ⟨h,linear x j,rfl⟩

private theorem seed_lt (h : Nat) : Matrix.Earlier (seed h) (seed (h+1)) := by
  have p : (Graph.seed (h+1)).Path [1] (Graph.seed h) := Graph.seed_path h (by decide)
  exact ⟨⟨h,[],rfl⟩,⟨h+1,[],rfl⟩,
    (shows_iff (Graph.clique_forest _ _) (Graph.clique_forest _ _)
      (Exact.seed h).shows (Exact.seed (h+1)).shows).mpr
        (p.strict (Graph.clique_forest _ _) (by decide))⟩

theorem live_prefix (nz : run h x j ≠ []) (le : i ≤ j) : run h x i ≠ [] :=
  fun eq => nz (EmptyAt.later (h := h) (x := x) eq le)

theorem step_lt (nz : run h x (j+1) ≠ []) :
    Matrix.Earlier (run h x (j+1)) (run h x j) := by
  obtain ⟨G,g,d⟩ := (generated h x j).model (live_prefix nz (Nat.le_succ _))
  obtain ⟨A,u,p,r,len⟩ := d.follow (u := [x+j]) g.forest
    (show expand (run h x j) (x+j) ≠ [] by rw [← step]; exact nz)
  have ne : u ≠ [] := by intro eq; rw [eq] at len; contradiction
  refine ⟨generated _ _ _, generated _ _ _, ?_⟩
  rw [step]
  exact (shows_iff (p.forest g.forest) g.forest r.shows d.shows).mpr
    (p.strict g.forest ne)

theorem later_lt (nz : run h x j ≠ []) (lt : i < j) :
    Matrix.Earlier (run h x j) (run h x i) := by
  induction j with
  | zero => omega
  | succ j ih =>
    rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ lt) with eq|sm
    · subst i
      exact step_lt nz
    exact (step_lt nz).trans (ih (live_prefix nz (Nat.le_succ _)) sm)

theorem in_cut (nz : run h x j ≠ []) : cut h (run h x j) := by
  cases j with
  | zero => exact seed_lt h
  | succ j => exact (later_lt nz (Nat.zero_lt_succ _)).trans (seed_lt h)

/-- A genuine copy has at least one vertex in each new block. -/
private theorem copied_width {G : Graph} {a r k : Nat} (d : Display G k M)
    (f : G.Forest) (p : G.Top a r) (v : Nat) : v+1 ≤ (expand M v).length := by
  cases r with
  | zero => exact (Nat.lt_irrefl _ p.pos).elim
  | succ r =>
    have l := p.edge.lt
    rw [expand,trimZeroRows,List.length_map,d.raw f p,d.splice_length (Nat.le_of_lt l)]
    have one : 1 ≤ G.last-a := by omega
    have m := Nat.mul_le_mul_right (v+1) one
    rw [Nat.one_mul] at m
    exact Nat.le_trans m (Nat.le_add_left _ _)

/-- On a nonempty generated term either the width drops by one or the new
width is at least the digit plus one. Zero digits are allowed. -/
theorem width_step (g : Matrix.Generated M) (nz : M ≠ []) (v : Nat) :
    (expand M v).length + 1 = M.length ∨ v+1 ≤ (expand M v).length := by
  obtain ⟨G,gen,e⟩ := g.model nz
  have d := e.choose_spec.1
  by_cases hit : ∃ a, G.Edge 1 a G.last
  · obtain ⟨a,edge⟩ := hit
    exact .inr (copied_width d gen.forest (Graph.selected_top d.colors
      (by decide : 0 < 1) edge) v)
  left
  rw [expand,trimZeroRows,List.length_map,d.none gen.forest hit,
    List.length_take,d.width,Nat.min_eq_left (Nat.le_succ _)]

/-- The finite pigeonhole step. If the next w moves from a word of width
at most w stay live, at least one new occurrence is visible to the bounded
test. Only the last nonemptiness hypothesis is needed. -/
theorem visible_within {w : Nat} (small : (run h x j).length ≤ w)
    (nz : run h x (j+w) ≠ []) :
    ∃ k, j < k ∧ k ≤ j+w ∧ k ≤ (run h x k).length := by
  induction w generalizing j with
  | zero =>
    have := List.length_pos_iff.mpr (live_prefix nz (Nat.le_add_right _ _))
    omega
  | succ w ih =>
    have now := live_prefix nz (Nat.le_add_right _ _)
    have alt := width_step (generated h x j) now (x+j)
    rw [← step] at alt
    rcases alt with del|copy
    · have smaller : (run h x (j+1)).length ≤ w := by omega
      have next : run h x (j+1+w) ≠ [] := by
        rw [show j+1+w = j+(w+1) by omega]
        exact nz
      obtain ⟨k,lt,le,b⟩ := ih smaller next
      exact ⟨k,by omega,by omega,b⟩
    exact ⟨j+1,Nat.lt_succ_self _,by omega,by omega⟩

theorem terminate_of_induction {I : BMSArray → Prop} (pos : 1 ≤ h)
    (inside : ∀ j, run h x j ≠ [] → I (run h x j))
    (ti : inductionOn I (fun M => marked h x M = false)) :
    ∃ t, EmptyAt h x t := by
  apply Classical.byContradiction
  intro no
  have nz (j : Nat) : run h x j ≠ [] := fun e => no ⟨j,e⟩
  have prog : ∀ M, I M → (∀ N, I N → Matrix.Earlier N M → marked h x N = false) →
      marked h x M = false := by
    intro M _ lower
    cases eq : marked h x M with
    | false => rfl
    | true =>
      obtain ⟨_,j,_,_,rfl⟩ := marked_iff.mp eq
      obtain ⟨k,lt,_,vis⟩ := visible_within (j := j) (h := h) (x := x) (Nat.le_refl _) (nz _)
      have yes := marked_iff.mpr ⟨pos,k,vis,nz k,rfl⟩
      have bad := lower _ (inside k (nz k)) (later_lt (nz k) lt)
      exact Bool.noConfusion (bad.symm.trans yes)
  have base := ti prog _ (inside 0 (nz 0))
  have yes : marked h x (run h x 0) = true :=
    marked_iff.mpr ⟨pos,0,Nat.zero_le _,nz 0,rfl⟩
  exact Bool.noConfusion (base.symm.trans yes)

/-- Reverse induction on the remaining part of a given finite run.
A marked predecessor can only occur at a strictly later time. -/
theorem induction_of_terminate (done : EmptyAt h x t) (I : BMSArray → Prop) :
    inductionOn I (fun M => marked h x M = false) := by
  intro prog M mem
  have aux (k j : Nat) (le : t ≤ j+k) (ij : I (run h x j))
      (nz : run h x j ≠ []) : marked h x (run h x j) = false := by
    induction k generalizing j with
    | zero => exact (nz (done.later le)).elim
    | succ k ih =>
      apply prog _ ij
      intro N lower below
      cases eq : marked h x N with
      | false => rfl
      | true =>
        obtain ⟨_,i,_,live,rfl⟩ := marked_iff.mp eq
        have lt : j < i := by
          rcases Nat.lt_trichotomy i j with lt|rfl|lt
          · exact ((below.trans (later_lt nz lt)).2.2.irrefl).elim
          · exact below.2.2.irrefl.elim
          exact lt
        exact eq.symm.trans (ih i (by omega) lower live)
  cases eq : marked h x M with
  | false => rfl
  | true =>
    obtain ⟨_,j,_,nz,rfl⟩ := marked_iff.mp eq
    exact eq.symm.trans (aux t j (Nat.le_add_left _ _) mem nz)

/-- One instance for the fixed cut, with input x a number parameter. -/
theorem fixed_cut (h : Nat) (pos : 1 ≤ h) :
    (∀ x, ∃ t, EmptyAt h x t) ↔
    (∀ x, inductionOn (cut h) (fun M => marked h x M = false)) := by
  constructor
  · intro total x
    obtain ⟨t,done⟩ := total x
    exact induction_of_terminate done _
  intro ti x
  exact terminate_of_induction pos (fun _ nz => in_cut nz) (ti x)

/-- A single induction predicate for the entire order. The parameter zero
is permitted in the induction sentence and never marks a term. -/
theorem whole_order :
    (∀ h, 1 ≤ h → ∀ x, ∃ t, EmptyAt h x t) ↔
    (∀ h x, inductionOn Matrix.Generated (fun M => marked h x M = false)) := by
  constructor
  · intro total h x
    cases h with
    | zero => intro _ M _; rfl
    | succ h =>
      obtain ⟨t,done⟩ := total (h+1) (Nat.succ_pos _) x
      exact induction_of_terminate done _
  intro ti h pos x
  exact terminate_of_induction pos (fun _ _ => generated _ _ _) (ti h x)

end FiniteCopy.CopyInduction

#print axioms FiniteCopy.CopyInduction.visible_within
#print axioms FiniteCopy.CopyInduction.fixed_cut
#print axioms FiniteCopy.CopyInduction.whole_order

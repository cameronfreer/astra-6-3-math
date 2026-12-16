import PivotClock
import MatrixInduction

/-!
Appendix D. A finite comparison of linear budgets using a prefix of
ones on a comparison play. The greedy play need not use that prefix.
-/

namespace FiniteCopy.UnitStart
open Matrix YesMetaZFC.BMS

variable {h b t k x : Nat}

/-- Trade k rows for k units of budget and debit the elapsed k steps.
The smaller play still has a strictly positive time bound. -/
theorem descend (h k : Nat) (pos : 0 < b)
    (s : Safe (Graph.seed (h + k)) b t) :
    k < t ∧ Safe (Graph.seed h) (b + k) (t - k) := by
  induction k generalizing b t with
  | zero => exact ⟨s.pos, s⟩
  | succ k ih =>
    have one : Fits b [1] := by rw [Fits]; exact ⟨pos, trivial⟩
    have next : Safe (Graph.seed (h+k)) (b+1) (t-1) :=
      s.travel (Graph.seed_path (h+k) (by decide : 0 < 1)) one
    obtain ⟨lt, safe⟩ := ih (Nat.succ_pos b) next
    exact ⟨by omega, safe.relax (by omega) (by omega)⟩

theorem trade (pos : 0 < b) (done : EmptyAt (h + k) b t) :
    k < t ∧ EmptyAt h (b + k) (t - k) :=
  let p := descend h k pos done.safe
  ⟨p.1, safe_iff.mp p.2⟩

theorem transfer (pos : 0 < b) (done : EmptyAt (h + x) b t) :
    EmptyAt h x t := by
  obtain ⟨_, p⟩ := descend h x pos done.safe
  exact safe_iff.mp (p.relax (Nat.le_add_left _ _) (Nat.sub_le _ _))

theorem fixed_positive (b : Nat) (pos : 0 < b) :
    (∀ h, 1 ≤ h → ∃ t, EmptyAt h b t) ↔
    (∀ h, 1 ≤ h → ∀ x, ∃ t, EmptyAt h x t) := by
  constructor
  · intro u h hpos x
    obtain ⟨t, d⟩ := u (h+x) (by omega)
    exact ⟨t, transfer pos d⟩
  exact fun u h hpos => u h hpos b

/-- At budget zero the first digit discards the last vertex. -/
theorem zero_start (h : Nat) : EmptyAt h 0 2 := by
  have f : (Graph.seed h).Forest := Graph.clique_forest _ _
  have step : (Graph.seed h).Native 0 ((Graph.seed h).truncate 0) :=
    .delete rfl (Graph.truncate_initial _ (Nat.zero_le _))
  have d := (Exact.seed h).choose_spec.1.native_exact f step
  rw [EmptyAt, linear, play_cons, linear, play_cons,
    d.choose_spec.1.last (step.forest f) rfl, play_nil]

theorem unit_induction :
    (∀ h, 1 ≤ h → ∃ t, EmptyAt h 1 t) ↔
    (∀ h x, CopyInduction.inductionOn Matrix.Generated
      (fun M => CopyInduction.marked h x M = false)) :=
  (fixed_positive 1 (by decide)).trans CopyInduction.whole_order

/-- Positive width m+1, obtained as one expansion at the taller seed. -/
def emptyWidth (h m b t : Nat) :=
  play (play (seed (h+1)) [m]) (linear b t) = []

theorem start (h m : Nat) :
    Exact (Graph.clique h m) (play (seed (h+1)) [m]) := by
  apply (Exact.seed (h+1)).path (Graph.clique_forest _ _)
  rcases Nat.eq_zero_or_pos m with rfl|pos
  · refine .cons (.delete rfl ⟨Nat.zero_le _, ?_⟩) (.nil _)
    intro j i y hy
    have l : y ≤ 0 := hy
    have no : ¬ i < y := by omega
    exact ⟨fun e => (no e.lt).elim, fun e => (no e.lt).elim⟩
  exact Graph.seed_path h pos

variable {m : Nat}

theorem width_test : Safe (Graph.clique h m) b t ↔ emptyWidth h m b t :=
  ⟨fun s => s.empty (Graph.clique_forest _ _) (start h m),
   fun d => greedy_budget (Graph.clique_forest _ _) (start h m)
     (Graph.Same.refl _).initial d⟩

theorem trim (h m : Nat) :
    (Graph.clique h (m+1)).Native 0 (Graph.clique h m) := by
  refine .delete rfl ⟨Nat.le_succ _, ?_⟩
  intro j i y hy
  have l : y ≤ m := hy
  rw [Graph.clique_edge, Graph.clique_edge]
  omega

theorem spend_width (h m k : Nat) (s : Safe (Graph.clique h (m+k)) b t) :
    k < t ∧ Safe (Graph.clique h m) (b+k) (t-k) := by
  induction k generalizing b t with
  | zero => exact ⟨s.pos, s⟩
  | succ k ih =>
    obtain ⟨lt, safe⟩ := ih (s.digit (trim h (m+k)) (Nat.zero_le b))
    exact ⟨by omega, safe.relax (by omega) (by omega)⟩

theorem width_trade (d : emptyWidth h (m+k) b t) :
    k < t ∧ emptyWidth h m (b+k) (t-k) :=
  let p := spend_width h m k (width_test.mpr d)
  ⟨p.1, width_test.mp p.2⟩

/-- At variable width even a fixed zero budget suffices. -/
theorem fixed_width_budget (h b : Nat) :
    (∀ m, ∃ t, emptyWidth h m b t) ↔
    (∀ m x, ∃ t, emptyWidth h m x t) := by
  constructor
  · intro all m x
    obtain ⟨t,d⟩ := all (m+x)
    have s := (spend_width h m x (width_test.mpr d)).2
    exact ⟨t, width_test.mp (s.relax (Nat.le_add_left _ _) (Nat.sub_le _ _))⟩
  exact fun all m => all m b

theorem width_seed (h b : Nat) :
    (∀ m, ∃ t, emptyWidth h m b t) ↔
    (∀ x, ∃ t, EmptyAt (h+1) x t) := by
  rw [fixed_width_budget]
  constructor
  · intro all x
    obtain ⟨t,d⟩ := all x (x+1)
    refine ⟨t+1, ?_⟩
    rw [EmptyAt, linear, play_cons]
    exact d
  intro all m x
  obtain ⟨t,d⟩ := all (m+x)
  cases t with
  | zero => exact (Nat.lt_irrefl _ d.safe.pos).elim
  | succ t =>
    rw [EmptyAt, linear, play_cons] at d
    have w : emptyWidth h (m+x) (m+x+1) t := d
    have s := (spend_width h m x (width_test.mpr w)).2
    exact ⟨t, width_test.mp (s.relax (by omega) (Nat.sub_le _ _))⟩

end FiniteCopy.UnitStart

#print axioms FiniteCopy.UnitStart.trade
#print axioms FiniteCopy.UnitStart.transfer
#print axioms FiniteCopy.UnitStart.fixed_positive
#print axioms FiniteCopy.UnitStart.zero_start
#print axioms FiniteCopy.UnitStart.unit_induction
#print axioms FiniteCopy.UnitStart.width_trade
#print axioms FiniteCopy.UnitStart.fixed_width_budget
#print axioms FiniteCopy.UnitStart.width_seed

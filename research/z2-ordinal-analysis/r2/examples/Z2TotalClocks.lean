import Std

/-! Timing and termination of the clock in z2-provably-total-functions.tex.
The finite-matrix tree embedding is an input to these abstract lemmas. -/

namespace Z2TotalClocks

def history {Digit : Type} (live : Nat → Bool) (digit : Nat → Digit) :
    Nat → List Digit
  | 0 => []
  | n + 1 =>
    let xs := history live digit n
    if live n then xs ++ [digit n] else xs

theorem history_legal {Digit : Type} (live : Nat → Bool) (digit : Nat → Digit)
    (legal : List Digit → Prop) (root : legal [])
    (step : ∀ t, legal (history live digit t) → live t = true →
      legal (history live digit t ++ [digit t])) :
    ∀ t, legal (history live digit t) := by
  intro t
  induction t with
  | zero => exact root
  | succ t ih =>
    cases h : live t with
    | false => simpa [history, h] using ih
    | true => simpa [history, h] using step t ih h

theorem step_iff_live {Digit Label : Type} (live : Nat → Bool)
    (digit : Nat → Digit) (legal : List Digit → Prop)
    (allLegal : ∀ t, legal (history live digit t))
    (rank : List Digit → Label) (lt : Label → Label → Prop)
    (irrefl : ∀ a, ¬ lt a a)
    (extension_decreases : ∀ xs d, legal xs → legal (xs ++ [d]) →
      lt (rank (xs ++ [d])) (rank xs)) (t : Nat) :
    lt (rank (history live digit (t + 1))) (rank (history live digit t))
      ↔ live t = true := by
  cases h : live t with
  | false => simp [history, h, irrefl]
  | true =>
    have next := allLegal (t + 1)
    simp only [history, h, if_pos] at next
    simpa [history, h] using
      extension_decreases (history live digit t) (digit t) (allLegal t) next

theorem first_failure_iff {Label : Type} (live : Nat → Bool) (g : Nat → Label)
    (lt : Label → Label → Prop)
    (step : ∀ t, lt (g (t + 1)) (g t) ↔ live t = true) (t : Nat) :
    (¬ lt (g (t + 1)) (g t) ∧ ∀ j < t, lt (g (j + 1)) (g j)) ↔
    (live t = false ∧ ∀ j < t, live j = true) := by
  simp only [step]
  cases live t <;> simp

theorem clock_stops {Label : Type} (lt : Label → Label → Prop)
    (wf : WellFounded lt) (g : Nat → Label) :
    ∃ t, ¬ lt (g (t + 1)) (g t) := by
  apply Classical.byContradiction
  intro noStop
  have falls (t : Nat) : lt (g (t + 1)) (g t) :=
    Classical.byContradiction fun h => noStop ⟨t, h⟩
  have avoid (a : Label) : ∀ t, g t ≠ a := by
    refine wf.induction (C := fun b => ∀ t, g t ≠ b) a ?_
    intro b ih t eq
    exact ih (g (t + 1)) (eq ▸ falls t) (t + 1) rfl
  exact avoid (g 0) 0 rfl

end Z2TotalClocks

/-
The only formal part of this project. The imported proof is due to
Nathanael Ackerman, Cameron Freer and Robin Knight. See README.md for
the locked source, proof credits and the interpretation of the types.
-/
import Palomar.Solution
import Lean

set_option autoImplicit false
set_option relaxedAutoImplicit false

namespace Smoothings

variable (R : ℕ → Type 1)

/-- A symbol of arity n belongs to R n. There are no function symbols. -/
def relational : FirstOrder.Language := ⟨fun _ => Empty, R⟩

instance : (relational R).IsRelational := fun _ => (inferInstance : IsEmpty Empty)

abbrev Sentence := (relational R).BoundedFormulaInf ℕ Empty 0
abbrev Table (D : Type) := (Σ t : (Σ n, R n), Fin t.1 → D) → Bool

def Models (φ : Sentence R) {D : Type} (x : Table R D) : Prop :=
  letI : (relational R).Structure D := {
    funMap := fun f => isEmptyElim f
    RelMap := fun {n} s a => x ⟨⟨n, s⟩, a⟩ = true
  }
  FirstOrder.Language.BoundedFormulaInf.Realize (M := D) φ Empty.elim Fin.elim0

def Same (x y : Table R ℕ) : Prop :=
  ∃ p : ℕ ≃ ℕ, ∀ n (s : R n) (a : Fin n → ℕ),
    x ⟨⟨n, s⟩, a⟩ = y ⟨⟨n, s⟩, fun i => p (a i)⟩

def onModels (φ : Sentence R) : Setoid {x : Table R ℕ // Models R φ x} :=
  Setoid.comap Subtype.val (⟨Same R, PalomarChallenge.isomorphic_equivalence R⟩ :
    Setoid (Table R ℕ))

/-- Input V to the path construction. All three clauses use the same sentence. -/
theorem spectrum :
    ∃ (S : ℕ → Type 1) (_ : Countable (Σ n, S n)) (φ : Sentence S),
      Cardinal.mk (Quotient (onModels S φ)) = Cardinal.aleph 1 ∧
      (∀ n (x : Table S (Fin n)), ¬ Models S φ x) ∧
      ¬ ∃ P : Set (Table S ℕ), P.Nonempty ∧ Perfect P ∧
        (∀ x ∈ P, Models S φ x) ∧ ∀ x ∈ P, ∀ y ∈ P, x ≠ y → ¬ Same S x y :=
  PalomarChallenge.independent_challenge

#print axioms PalomarChallenge.independent_challenge
#print axioms spectrum

open Lean in
run_cmd do
  for root in #[``PalomarChallenge.independent_challenge, ``spectrum] do
    let axs ← collectAxioms root
    for ax in axs do
      unless #[``propext, ``Classical.choice, ``Quot.sound].contains ax do
        throwError "Additional axiom {ax} in {root}"
  logInfo "SV: both axiom closures checked."

end Smoothings

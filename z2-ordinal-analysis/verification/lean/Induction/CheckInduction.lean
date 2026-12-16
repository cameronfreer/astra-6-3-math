import Lean.Elab.Command
import DigitBounds
import ActiveLetters

/-! Independent type ascriptions and a proof-term dependency scan.
The scan follows the values as well as the types of checked declarations. -/

open Lean FiniteCopy FiniteCopy.CopyInduction YesMetaZFC.BMS

example (h : Nat) (pos : 1 ≤ h) :
    (∀ x, ∃ t, Matrix.play (seed h) (linear x t) = []) ↔
    (∀ x, (∀ M, Matrix.Earlier M (seed (h+1)) →
        (∀ N, Matrix.Earlier N (seed (h+1)) → Matrix.Earlier N M →
          marked h x N = false) → marked h x M = false) →
      ∀ M, Matrix.Earlier M (seed (h+1)) → marked h x M = false) :=
  fixed_cut h pos

example :
    (∀ h, 1 ≤ h → ∀ x, ∃ t, Matrix.play (seed h) (linear x t) = []) ↔
    (∀ h x, (∀ M, Matrix.Generated M →
        (∀ N, Matrix.Generated N → Matrix.Earlier N M →
          marked h x N = false) → marked h x M = false) →
      ∀ M, Matrix.Generated M → marked h x M = false) :=
  whole_order

example (h x : Nat) (M : BMSArray) : marked h x M = true ↔
    1 ≤ h ∧ ∃ j, j ≤ M.length ∧ Matrix.play (seed h) (linear x j) ≠ [] ∧
      Matrix.play (seed h) (linear x j) = M := marked_iff

example (h k t b : Nat) (pos : 0 < b)
    (done : Matrix.play (seed (h+k)) (linear b t) = []) :
    k < t ∧ Matrix.play (seed h) (linear (b+k) (t-k)) = [] :=
  UnitStart.trade pos done

example (h x t : Nat) (done : Matrix.play (seed (h+x)) (linear 1 t) = []) :
    Matrix.play (seed h) (linear x t) = [] :=
  UnitStart.transfer (by decide) done

example (b : Nat) (pos : 0 < b) :
    (∀ h, 1 ≤ h → ∃ t, Matrix.play (seed h) (linear b t) = []) ↔
    (∀ h, 1 ≤ h → ∀ x, ∃ t, Matrix.play (seed h) (linear x t) = []) :=
  UnitStart.fixed_positive b pos

example :
    (∀ h, 1 ≤ h → ∃ t, Matrix.play (seed h) (linear 1 t) = []) ↔
    (∀ h x, (∀ M, Matrix.Generated M →
        (∀ N, Matrix.Generated N → Matrix.Earlier N M →
          marked h x N = false) → marked h x M = false) →
      ∀ M, Matrix.Generated M → marked h x M = false) :=
  UnitStart.unit_induction

example (h : Nat) : Matrix.play (seed h) (linear 0 2) = [] :=
  UnitStart.zero_start h

example (G : Graph) (h : Nat) (order : ∀ ⦃x y⦄, x < y → y ≤ G.last → G.Edge 0 x y)
    (bound : ∀ ⦃j x y⦄, G.Edge j x y → j ≤ h) : Acc (FreeGraphs.Move 0) G :=
  FreeGraphs.arbitrary_graph order bound

example : ¬ Acc (FreeGraphs.Move 1) (Graph.seed 1) :=
  FreeGraphs.weak_not_accessible

example (h m k b t : Nat)
    (d : Matrix.play (Matrix.play (seed (h+1)) [m+k]) (linear b t) = []) :
    k < t ∧ Matrix.play (Matrix.play (seed (h+1)) [m]) (linear (b+k) (t-k)) = [] :=
  UnitStart.width_trade d

example (h b : Nat) :
    (∀ m, ∃ t, Matrix.play (Matrix.play (seed (h+1)) [m]) (linear b t) = []) ↔
    (∀ x, ∃ t, Matrix.play (seed (h+1)) (linear x t) = []) :=
  UnitStart.width_seed h b

open FiniteCopy.Permissions in
example (α : Type) (D : Table α) (l : List α) (all : ∀ x, x ∈ l) :
    WellFounded (fun F G => ∃ v, Step D F G v) ↔
    ∀ a, ¬∃ u v, Reach D a u ∧ D.arc u v true ∧ Reach D v a :=
  classification D l all

open FiniteCopy.Permissions in
example (α : Type) (D : Table α) (l : List α) (all : ∀ x, x ∈ l) (G : Network α) :
    Acc (fun F H => ∃ v, Step D F H v) G ↔
    ∀ i j, i < j → j ≤ G.last → ∀ a, G.label i j = some a →
    ∀ b, Reach D a b → ¬∃ u v, Reach D b u ∧ D.arc u v true ∧ Reach D v b :=
  at_network D l all G

open FiniteCopy.Permissions in
example (α : Type) (D : Table α) (h m b t : Nat)
    (bound : ∀ a k, Chain D a k → k < h)
    (hit : h = 0 ∨ ∃ a, Chain D a (h-1)) :
    (∀ G : Network α, G.last < m+1 → ∀ u, Trail D G u → Fits b u → u.length < t) ↔
      Matrix.play (Matrix.play (seed (h+1)) [m]) (linear b t) = [] :=
  exact_clock D ⟨bound, hit⟩ m b t

open FiniteCopy.Permissions in
example (α : Type) (D : Table α) (h m i t : Nat) (f : Nat → Nat)
    (mono : ∀ ⦃u v⦄, u ≤ v → f u ≤ f v)
    (bound : ∀ a k, Chain D a k → k < h)
    (hit : h = 0 ∨ ∃ a, Chain D a (h-1)) :
    (∀ G : Network α, G.last ≤ m → ∀ u, Trail D G u → Under f i u → u.length < t) ↔
      Matrix.play (Matrix.play (seed (h+1)) [m]) (digits f i t) = [] :=
  exact_schedule D ⟨bound, hit⟩ mono m i t

private partial def dependencies (e : Environment) (n : Lean.Name) : StateM NameSet Unit := do
  if (← get).contains n then return
  modify (·.insert n)
  let some info := e.checked.get.find? n | panic! s!"missing kernel declaration {n}"
  for m in info.type.getUsedConstants do dependencies e m
  if let some v := info.value? (allowOpaque := true) then
    for m in v.getUsedConstants do dependencies e m
  if let .inductInfo i := info then
    for m in i.ctors do dependencies e m

run_cmd do
  let env ← getEnv
  let cuts := [``fixed_cut, ``whole_order, ``UnitStart.unit_induction]
  let units := [``UnitStart.trade, ``UnitStart.transfer, ``UnitStart.fixed_positive,
    ``UnitStart.unit_induction]
  let widths := [``UnitStart.width_trade, ``UnitStart.fixed_width_budget, ``UnitStart.width_seed]
  let networks := [``FiniteCopy.Permissions.exact_clock]
  let schedules := [``FiniteCopy.Permissions.exact_schedule]
  for n in [``fixed_cut, ``whole_order, ``UnitStart.zero_start] ++ units ++ widths ++ networks ++ schedules do
    let s := ((dependencies env n).run {}).2
    let relevant := s.toList.filter fun m =>
      m.toString.contains "FiniteCopy." || m.toString.contains "YesMetaZFC."
    let used := relevant.filter fun m => !(m.toString.contains "CopyInduction." || m.toString.contains "UnitStart." ||
      m.toString.contains "Permissions.")
    let avoid := [``FiniteCopy.greedy_total, ``FiniteCopy.Matrix.wellFounded,
      ``FiniteCopy.Graph.generated_wf, ``FiniteCopy.section_wf,
      ``FiniteCopy.Matrix.descent_wf, ``FiniteCopy.Matrix.Exact.acc,
      ``FiniteCopy.duration, ``FiniteCopy.clock, ``FiniteCopy.duration_empty]
    for a in avoid do
      if s.contains a then throwError "unexpected dependency {a} in {n}"
    let requiredCuts := [``FiniteCopy.CopyInduction.visible_within,
      ``FiniteCopy.CopyInduction.width_step, ``FiniteCopy.Matrix.Earlier.trans,
      ``FiniteCopy.Matrix.Display.splice_length]
    let requiredUnits := [``FiniteCopy.Graph.seed_path, ``FiniteCopy.Safe.travel,
      ``FiniteCopy.Safe.empty, ``FiniteCopy.EmptyAt.safe]
    let requiredWidths := [``UnitStart.trim, ``UnitStart.start, ``FiniteCopy.Safe.digit,
      ``FiniteCopy.Safe.empty, ``FiniteCopy.greedy_budget]
    let requiredNetworks := [``FiniteCopy.Permissions.Palette.lift,
      ``FiniteCopy.Permissions.Cover.decrease, ``FiniteCopy.Safe.path,
      ``FiniteCopy.Permissions.Scale.section_at, ``UnitStart.width_test]
    let requiredSchedules := [``FiniteCopy.Permissions.Palette.lift,
      ``FiniteCopy.Permissions.Cover.reply, ``FiniteCopy.Permissions.survive,
      ``FiniteCopy.Permissions.greedy_prefix, ``FiniteCopy.greedy_pair]
    let required := [``YesMetaZFC.BMS.expand] ++
      (if cuts.contains n then requiredCuts else []) ++
      (if units.contains n then requiredUnits else []) ++
      (if widths.contains n then requiredWidths else []) ++
      (if networks.contains n then requiredNetworks else []) ++
      (if schedules.contains n then requiredSchedules else [])
    for a in required do
      unless s.contains a do throwError "missing expected dependency {a} in {n}"
    logInfo m!"{n}: {relevant.length} project declarations, {used.length} from Pivot"
    logInfo m!"{n}: {used}"

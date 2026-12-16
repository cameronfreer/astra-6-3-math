import NetworkTermination

/-!
Exact criterion at an individual starting network. An unvisited cycle
must not count against a play that cannot possibly reach it.
-/

namespace FiniteCopy.Permissions
open Graph
variable {α : Type} {D : Table α} {a b : α} {F G : Network α} {v : Nat}

/-- Only letters that can reach a marked closed walk are dangerous. -/
def Good (D : Table α) (a : α) := ∀ z, Reach D a z → ¬ Strict D z z

def AtGood (D : Table α) (o : Option α) := ∀ a, o = some a → Good D a

def Clean (D : Table α) (G : Network α) :=
  ∀ i j, i < j → j ≤ G.last → AtGood D (G.label i j)

def restricted (D : Table α) : Table α := ⟨fun x y c => Good D x ∧ D.arc x y c⟩

theorem Good.next (p : Good D a) (t : Reach D a b) : Good D b :=
  fun z l => p z (t.trans l)

theorem forget (p : Reach (restricted D) a b) : Reach D a b := by
  induction p with
  | stay => exact .stay _
  | step e _ ih => exact .step e.2 ih

theorem restrict_walk (p : Reach D a b) (q : Good D a) : Reach (restricted D) a b := by
  induction p with
  | stay => exact .stay _
  | step e _ ih => exact .step ⟨q, e⟩ (ih (q.next (.step e (.stay _))))

theorem restrict_strict (p : Strict D a b) (q : Good D a) : Strict (restricted D) a b := by
  obtain ⟨x, y, u, e, w⟩ := p
  exact ⟨x, y, restrict_walk u q, ⟨q.next u, e⟩, restrict_walk w
    (q.next (u.trans (.step e (.stay _))))⟩

theorem restricted_safe (D : Table α) : SafeTable (restricted D) := by
  rintro a ⟨x, y, p, e, w⟩
  exact e.1 a (.step e.2 (forget w)) ⟨x, y, forget p, e.2, forget w⟩

theorem May.act {u w : Option α} (p : May D u w) (q : AtGood D u) :
    AtGood D w ∧ May (restricted D) u w := by
  constructor
  · intro b eq
    obtain ⟨a, ha, t⟩ := p b eq
    exact (q a ha).next t
  intro b eq
  obtain ⟨a, ha, t⟩ := p b eq
  exact ⟨a, ha, restrict_walk t (q a ha)⟩

theorem Step.active (p : Step D F G v) (c : Clean D G) :
    Clean D F ∧ Step (restricted D) F G v := by
  cases p with
  | trim size m =>
    have both := fun x y (lt : x < y) (le : y ≤ F.last) =>
      (m x y lt le).act (c x y lt (by omega))
    exact ⟨fun x y lt le => (both x y lt le).1, .trim size
      (fun x y lt le => (both x y lt le).2)⟩
  | expand u r ub eq _ pos size m =>
    have pivot := c u G.last ub (Nat.le_refl _) r eq
    have src (x : Nat) := c (old u G.last x) G.last (old_lt ub _) (Nat.le_refl _)
    constructor
    · intro x y lt le
      have t := m x y lt le
      by_cases loc : Local u G.last x y
      · exact ((t.1 loc).act (c _ _ (loc.old_lt ub lt) (Nat.le_of_lt (old_lt ub _)))).1
      exact ((t.2 loc).2.1.act (src x)).1
    refine .expand u r ub eq _ pos size ?_
    intro x y lt le
    have t := m x y lt le
    constructor
    · intro loc
      exact ((t.1 loc).act (c _ _ (loc.old_lt ub lt) (Nat.le_of_lt (old_lt ub _)))).2
    intro o
    obtain ⟨strict, s, w⟩ := t.2 o
    refine ⟨fun z hz => restrict_strict (strict z hz) pivot, (s.act (src x)).2, ?_⟩
    rcases Nat.eq_or_lt_of_le (old_ge (outside_right o lt) G.last) with same|small
    · exact .inl same.symm
    exact .inr (((w.resolve_left (Nat.ne_of_gt small)).act
      (c _ _ small (Nat.le_of_lt (old_lt ub _)))).2)

theorem access_clean (c : Clean D G) (l : List α) (all : ∀ a, a ∈ l) : Acc (Move D) G := by
  have h := ((classification (restricted D) l all).mpr (restricted_safe D)).apply G
  induction h with
  | intro A _ ih =>
    refine .intro _ ?_
    rintro B ⟨v, t⟩
    obtain ⟨ok, step⟩ := t.active c
    exact ih B ⟨v, step⟩ ok

/-- A bad edge at the last vertex can renew itself even with digit one.
Put the dangerous letter on the single crossing between copies of the
pivot. All other entries may be erased. -/
theorem renew {i : Nat} (lt : i < G.last) (e : G.label i G.last = some a)
    (p : Reach D a b) (bad : Strict D b b) :
    ∃ F, Step D F G 1 ∧ i < G.last ∧ G.last ≤ F.last ∧ F.label i G.last = some b := by
  let t := G.last + (G.last-i) - 1
  let L := fun x y => if x = i ∧ y = G.last then some b else none
  let B : Network α := ⟨t, L⟩
  have bl : G.last ≤ t := by unfold t; omega
  have val : B.label i G.last = some b := if_pos ⟨rfl, rfl⟩
  refine ⟨B, .expand i a lt e 1 (Nat.zero_lt_succ _) ?_ ?_, lt, bl, val⟩
  · change t + 1 = _
    rw [Nat.mul_one]
    omega
  intro x y xy yl
  by_cases atPair : x = i ∧ y = G.last
  · obtain ⟨rfl, rfl⟩ := atPair
    have cross : ¬ Local x G.last x G.last := by
      have eq : place x G.last 1 x = G.last := by
        unfold place
        rw [Nat.mul_one]
        omega
      have z := block_place (Nat.le_refl x) lt 1
      rw [eq] at z
      unfold Local
      rw [block_zero lt lt, z]
      omega
    have oldEnd : old x G.last G.last = x := by
      have h := old_place (Nat.le_refl x) lt 1
      rw [place, Nat.mul_one, show x + (G.last-x) = G.last by omega] at h
      exact h
    refine ⟨fun q => (cross q).elim, fun _ => ⟨?_, ?_, Or.inl oldEnd⟩⟩
    · intro z ez
      have bz : b = z := Option.some.inj (val.symm.trans ez)
      subst z
      exact bad.left p
    intro z ez
    have bz : b = z := Option.some.inj (val.symm.trans ez)
    subst z
    exact ⟨a, by rw [old_fixed lt lt]; exact e, p⟩
  have blank : B.label x y = none := if_neg atPair
  have ok (o : Option α) : May D o (B.label x y) := by
    intro z ez
    rw [blank] at ez
    contradiction
  exact ⟨fun _ => ok _, fun _ => ⟨fun z ez => by rw [blank] at ez; contradiction,
    ok _, Or.inr (ok _)⟩⟩

theorem clean_of_access (d : Acc (Move D) G) : Clean D G := by
  induction d with
  | intro A _ ih =>
    intro i j lt le x e b p bad
    rcases Nat.eq_or_lt_of_le le with rfl|jl
    · obtain ⟨B, step, left, right, link⟩ := renew lt e p bad
      exact ih B ⟨1, step⟩ _ _ left right b link b (.stay _) bad
    let B : Network α := ⟨A.last - 1, A.label⟩
    have step : Move D B A :=
      ⟨0, .trim (show A.last - 1 + 1 = A.last by omega)
        (fun _ _ _ _ z ez => ⟨z, ez, .stay _⟩)⟩
    exact ih B step i j lt (show j ≤ A.last - 1 by omega) x e b p bad

theorem at_network (D : Table α) (l : List α) (all : ∀ a, a ∈ l) (G : Network α) :
    Acc (Move D) G ↔ ∀ i j, i < j → j ≤ G.last → ∀ a, G.label i j = some a →
        ∀ z, Reach D a z → ¬ Strict D z z :=
  ⟨clean_of_access, fun c => access_clean c l all⟩

end FiniteCopy.Permissions

#print axioms FiniteCopy.Permissions.renew
#print axioms FiniteCopy.Permissions.at_network

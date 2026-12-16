import PivotRepresent

/-!
Appendix F. Well-foundedness for all finite forward graphs. Row 0
records the order of the vertices. Rows 1 through h are arbitrary.
We even allow edge erasure and arbitrary truncations after copying.
The empty graph is terminal, so it suffices to consider nonempty graphs.
-/

namespace FiniteCopy.FreeGraphs
open Graph Ranks

/-- The old vertices may carry extra edges in every real colour. -/
def Keeps (F G : Graph) : Prop :=
  F.Ordered ∧ ∀ ⦃j x y⦄, F.Edge j x y → G.Edge j x y

/-- The flag k adds k to the crossing threshold only. For k = 0 the
pivot may have any positive colour. The endpoint of the new graph
selects an arbitrary finite prefix of the copies. -/
inductive Move (k : Nat) (F G : Graph) : Prop
  | trim (lt : F.last < G.last) (sub : Keeps F G)
  | expand (a r : Nat) (pos : 0 < r) (pivot : G.Edge r a G.last)
      (sub : Keeps F (G.copy a (r+k) F.last))

variable {h : Nat} {G F : Graph} {u : Word}

theorem Keeps.restrict (s : Keeps F G) (d : Adorn h G u) : Adorn h F u :=
  ⟨fun _ _ _ e => d.height (s.2 e), s.1, fun _ _ _ e => d.rows (s.2 e)⟩

/-- A seed one row taller supplies the required complete graph.
Forget the surplus edges, even when the given graph is not a forest. -/
theorem adorn_all (z : G.Ordered) (ht : G.Height h) :
    ∃ u, Adorn (h+1) G u := by
  obtain ⟨v, d⟩ := seed_rep (h+1)
  obtain ⟨w, e, _⟩ := d.copy (seed_top h).pos (seed_top h).edge G.last
  have full := e.initial (seed_child h G.last).initial
  have sub : Keeps G (clique h G.last) :=
    ⟨z, fun _ _ _ f => clique_edge.mpr ⟨f.lt, f.le_last, ht f⟩⟩
  exact ⟨w, sub.restrict full⟩

theorem smaller (d : Adorn h G u) (m : Move 0 F G) :
    ∃ v, Adorn h F v ∧ v F.last ◁ u G.last := by
  cases m with
  | trim lt sub => exact ⟨u, sub.restrict d, d.before lt (Nat.le_refl _)⟩
  | expand a r pos p sub =>
    obtain ⟨v, e, lt⟩ := d.copy pos p F.last
    exact ⟨v, sub.restrict e, lt⟩

theorem accessible (d : Adorn h G u) : Acc (Move 0) G := by
  suffices ∀ l : Level, ∀ A : Graph, ∀ w : Word, Adorn h A w → w A.last = l →
      Acc (Move 0) A from this _ G u d rfl
  intro l
  induction l using before_wf.induction with
  | h l ih =>
    intro A w ha eq
    refine .intro _ ?_
    intro B m
    obtain ⟨v, hv, lt⟩ := smaller ha m
    exact ih _ (by rw [←eq]; exact lt) B v hv rfl

theorem arbitrary_graph (z : G.Ordered) (ht : G.Height h) : Acc (Move 0) G := by
  obtain ⟨u, d⟩ := adorn_all z ht
  exact accessible d

/-- With the weak crossing threshold, one copy step at digit one
reproduces every edge of the original two-vertex seed, and only those. -/
theorem weak_same : (seed 1).Same ((seed 1).copy 0 2 1) := by
  refine ⟨rfl, fun j x y => ?_⟩
  by_cases xy : x < y
  · have loc : ¬ Local 0 (seed 1).last x y := by
      change ¬ Local 0 1 x y
      simp only [Local, block, Nat.sub_zero, Nat.div_one]
      omega
    have old0 (i : Nat) : old 0 (seed 1).last i = 0 :=
      Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ (old_lt (Nat.zero_lt_succ 0) i))
    rw [copy_cross loc, old0, old0]
    change (clique 1 1).Edge j x y ↔
      x < y ∧ y ≤ 1 ∧ j < 2 ∧ (clique 1 1).Edge j 0 1 ∧ _
    rw [clique_edge, clique_edge]
    exact ⟨fun e => ⟨xy, e.2.1, by omega, ⟨by decide, by decide, e.2.2⟩, Or.inl rfl⟩,
      fun e => ⟨xy, e.2.1, by omega⟩⟩
  exact ⟨fun e => (xy e.lt).elim, fun e => (xy e.lt).elim⟩

theorem weak_loop : Move 1 (seed 1) (seed 1) :=
  .expand 0 1 (by decide) (seed_top 0).edge
    ⟨fun _ _ xy l => (clique_forest 1 1).zero xy l,
     fun j x y e => (weak_same.edges j x y).mp e⟩

theorem weak_not_accessible : ¬ Acc (Move 1) (seed 1) := by
  suffices ∀ A : Graph, Acc (Move 1) A → Move 1 A A → False from
    fun a => this _ a weak_loop
  intro A a
  induction a with
  | intro A _ ih => exact fun m => ih A m m

end FiniteCopy.FreeGraphs

#print axioms FiniteCopy.FreeGraphs.arbitrary_graph
#print axioms FiniteCopy.FreeGraphs.weak_same
#print axioms FiniteCopy.FreeGraphs.weak_not_accessible

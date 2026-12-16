import UnitStart
import NetworkTermination

/-!
Appendix E. Exact finite deadlines. Networks here are nonempty. A play
through nonempty networks of length t contradicts stopping by time t,
since the last vertex would need at least one more deletion.
The proof uses finite simulations in both directions and needs no proof
of well-foundedness. The final comparison is with the BM4 computation.
-/

namespace FiniteCopy.Permissions
open Graph

variable {α : Type} {D : Table α} {G F : Network α}
  {A B : Graph} {h r a v t b m i j x y : Nat} {u : List Nat}

inductive Trail (D : Table α) : Network α → List Nat → Prop
  | nil (G : Network α) : Trail D G []
  | step {G F : Network α} {v : Nat} {u : List Nat} : Step D F G v → Trail D F u → Trail D G (v :: u)

def Deadline (D : Table α) (m b t : Nat) :=
  ∀ G : Network α, G.last < m → ∀ u, Trail D G u → Fits b u → u.length < t

theorem deadline_zero (D : Table α) (b t : Nat) : Deadline D 0 b t :=
  fun G e => (Nat.not_lt_zero G.last e).elim

/-- A covering forest has the same vertices and sufficient edge rows. -/
structure Cover (s : Scale D) (G : Network α) (A : Graph) : Prop where
  last : A.last = G.last
  holds : ∀ ⦃x y : Nat⦄, x < y → y ≤ G.last →
    ∀ ⦃c⦄, G.label x y = some c → A.Edge (s.weight c) x y

variable {s : Scale D}

theorem Cover.may (p : Cover s G A) (f : A.Forest) (xy : x < y) (le : y ≤ G.last)
    {w : Option α} {z : α} (req : May D (G.label x y) w) (hw : w = some z) :
    A.Edge (s.weight z) x y := by
  obtain ⟨c, e, q⟩ := req z hw
  exact f.down (s.weak q) (p.holds xy le e)

theorem Cover.reply (p : Cover s G A) (f : A.Forest) (ht : A.Height h)
    (st : Step D F G v) :
    ∃ B, Cover s F B ∧ B.Forest ∧ B.Height h ∧
      ∃ w, A.Path w B ∧ Within v w ∧ w ≠ [] := by
  cases st with
  | trim sz req =>
    let B : Graph := ⟨F.last, A.mark⟩
    have l : B.last + 1 = A.last := sz.trans p.last.symm
    have pre : B.Initial A := by
      refine ⟨by omega, ?_⟩
      intro k i j hj
      have hj' : j ≤ A.last := by omega
      simp only [Edge, hj, hj']
      exact Iff.rfl
    refine ⟨B, ⟨rfl, ?_⟩, pre.forest f, pre.height ht, [0],
      .cons (.delete l pre) (.nil _), fun i e => by simp at e; omega, by simp⟩
    intro i j ij jl c hc
    exact (pre.agree _ _ _ jl).mpr (p.may f ij (by omega) (req _ _ ij jl) hc)
  | expand a r lt pv v pos sz req =>
    have pivot : A.Edge (s.weight r) a A.last := by
      rw [p.last]
      exact p.holds lt (Nat.le_refl _) pv
    let act : Action := ⟨a, s.weight r, v, F.last⟩
    have ok : act.Valid A := by
      rw [← p.last] at sz
      have inc := Nat.mul_pos (Nat.sub_pos_of_lt pivot.lt) pos
      exact ⟨s.pos _, pivot, pos, by change A.last ≤ F.last; omega, Nat.le_of_eq sz⟩
    have digits : Within v (act.digits h A) :=
      Graph.prepare_within pos (Nat.le_refl _) A h _ _ _ _
    refine ⟨A.copy a (s.weight r) F.last, ⟨rfl, ?_⟩, f.copy (s.pos r) pivot _,
      ht.copy _ _ _, act.digits h A, ok.path f ht, digits, Action.digits_ne _ _ _⟩
    intro i j ij jl c hc
    obtain ⟨lo, hi⟩ := req _ _ ij jl
    by_cases loc : Local a A.last i j
    · refine (copy_local loc).mpr ⟨ij, jl, ?_⟩
      rw [p.last] at loc ⊢
      exact p.may f (loc.old_lt lt ij) (Nat.le_of_lt (old_lt lt j)) (lo loc) hc
    refine (copy_cross loc).mpr ⟨ij, jl, ?_⟩
    rw [p.last] at loc ⊢
    obtain ⟨marked, src, dest⟩ := hi loc
    refine ⟨s.strict (marked _ hc), p.may f (old_lt lt i) (Nat.le_refl _) src hc, ?_⟩
    rcases Nat.eq_or_lt_of_le (old_ge (outside_right loc ij) G.last) with e|q
    · exact Or.inl e.symm
    exact Or.inr (p.may f q (Nat.le_of_lt (old_lt lt j))
      (dest.resolve_left (Nat.ne_of_gt q)) hc)

theorem Cover.decrease (p : Cover s G A) (f : A.Forest) (ht : A.Height h)
    (safe : Safe A b t) (st : Step D F G v) (le : v ≤ b) :
    ∃ B, Cover s F B ∧ B.Forest ∧ B.Height h ∧ Safe B (b+1) (t-1) := by
  obtain ⟨B, q, fo, hh, _, path, digits, ne⟩ := p.reply f ht st
  exact ⟨B, q, fo, hh, safe.path path (digits.fits.higher le) ne⟩

theorem Trail.short (w : Trail D G u) (p : Cover s G A) (f : A.Forest)
    (ht : A.Height h) (safe : Safe A b t) (fits : Fits b u) : u.length < t := by
  induction w generalizing A b t with
  | nil => exact safe.pos
  | step st _ ih =>
    rw [Fits] at fits
    obtain ⟨B, q, ff, hh, sf⟩ := p.decrease f ht safe st fits.1
    have bound := ih q ff hh sf fits.2
    rw [List.length_cons]
    omega

theorem stop_of_clock (s : Scale D) (bound : ∀ c, s.weight c ≤ h)
    (done : UnitStart.emptyWidth h m b t) : Deadline D (m+1) b t := by
  intro G len u w l
  have p : Cover s G (clique h G.last) :=
    ⟨rfl, fun _ _ ij jl c _ => clique_edge.mpr ⟨ij, jl, bound c⟩⟩
  obtain ⟨k,e⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt_succ len)
  rw [e] at done
  have q := (UnitStart.spend_width h G.last k (UnitStart.width_test.mpr done)).2
  exact w.short p (clique_forest _ _) (clique_height _ _)
    (q.relax (Nat.le_add_right _ _) (Nat.sub_le _ _)) l

/-- A table has height h if h is the least strict bound for marked count.
Empty alphabets have height zero. -/
def MarkHeight (D : Table α) (h : Nat) :=
  (∀ a k, Chain D a k → k < h) ∧ (h = 0 ∨ ∃ a, Chain D a (h-1))

theorem MarkHeight.bounded (z : MarkHeight D h) :
    ∃ s : Scale D, ∀ c, s.weight c ≤ h := by
  have ex (x : α) := maximum (Chain D x) h (.nil _)
  let v (x : α) := (ex x).choose
  have good (x : α) : Chain D x (v x) := (ex x).choose_spec.2.1
  refine ⟨⟨fun x => v x + 1, fun _ => Nat.succ_pos _, good,
    fun x i t => Nat.lt_succ_of_le ((ex x).choose_spec.2.2 i (Nat.le_of_lt (z.1 _ _ t)) t)⟩,
    fun x => z.1 x (v x) (good x)⟩

/-- A sequence of h letters along which every strict drop is available. -/
structure Palette (D : Table α) (h : Nat) where
  col : Nat → Option α
  blank : col 0 = none
  pos : ∀ i, 0 < i → i ≤ h → ∃ c, col i = some c
  lower : ∀ ⦃i j c d⦄, i < j → j ≤ h → col i = some c → col j = some d → Strict D d c

theorem MarkHeight.palette (z : MarkHeight D h) : Nonempty (Palette D h) := by
  obtain ⟨s, bnd⟩ := z.bounded
  rcases z.2 with e | ⟨a,w⟩
  · refine ⟨⟨fun _ => none, rfl, fun _ p l => by omega,
      fun _ _ _ _ p l _ _ => by omega⟩⟩
  have e : s.weight a = h := by
    have := bnd a
    have := s.bounds _ _ w
    omega
  obtain ⟨g, _, _, steps⟩ := s.section_at a
  rw [e] at steps
  refine ⟨⟨fun i => if i = 0 then none else some (g i), rfl,
    fun i p _ => ⟨g i, if_neg (Nat.ne_of_gt p)⟩, ?_⟩⟩
  intro i j c d ij le ei ej
  have p : i ≠ 0 := by intro ie; simp [ie] at ei
  simp only [if_neg p, Option.some.injEq] at ei
  simp only [if_neg (Nat.ne_of_gt (Nat.zero_lt_of_lt ij)), Option.some.injEq] at ej
  rw [← ei, ← ej]
  exact steps i j (Nat.pos_of_ne_zero p) ij le

/-- Read just the greatest occupied row, using zero when none is present. -/
def peak (G : Graph) (x y : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => if G.Edge (k+1) x y then k+1 else peak G x y k

theorem peak_le (A : Graph) (x y h : Nat) : peak A x y h ≤ h := by
  induction h with
  | zero => exact Nat.le_refl _
  | succ h ih =>
    rw [peak]
    split
    · exact Nat.le_refl _
    exact Nat.le_succ_of_le ih

theorem edge_peak (e : A.Edge i x y) (le : i ≤ h) : i ≤ peak A x y h := by
  induction h with
  | zero => exact le
  | succ h ih =>
    rw [peak]
    split
    · exact le
    next ne =>
      rcases Nat.eq_or_lt_of_le le with rfl|lt
      · contradiction
      exact ih (Nat.le_of_lt_succ lt)

theorem peak_edge (p : 0 < peak A x y h) : A.Edge (peak A x y h) x y := by
  induction h with
  | zero => exact (Nat.lt_irrefl _ p).elim
  | succ h ih =>
    rw [peak] at p ⊢
    split <;> rename_i test
    · exact test
    rw [if_neg test] at p
    exact ih p

namespace Palette
variable (p : Palette D h)

def read (A : Graph) : Network α :=
  ⟨A.last, fun i j => p.col (peak A i j h)⟩

theorem nonzero {x : Nat} {c : α} (e : p.col x = some c) : 0 < x := by
  apply Nat.pos_of_ne_zero
  intro eq
  rw [eq,p.blank] at e
  contradiction

theorem may (le : i ≤ j) (jle : j ≤ h) : May D (p.col j) (p.col i) := by
  intro c ci
  rcases Nat.eq_or_lt_of_le le with e|lt
  · subst j
    exact ⟨c, ci, Reach.stay _⟩
  obtain ⟨a, aj⟩ := p.pos j (Nat.zero_lt_of_lt lt) jle
  exact ⟨a, aj, (p.lower lt jle ci aj).reach⟩

theorem lift (e : A.Native v B) (ht : A.Height h) :
    Step D (p.read B) (p.read A) v := by
  cases e with
  | delete size pre =>
    refine .trim size ?_
    intro x y xy le
    apply p.may _ (peak_le A x y h)
    by_cases zero : peak B x y h = 0
    · exact zero ▸ Nat.zero_le _
    have sub := (pre.agree _ _ _ le).mp (peak_edge (Nat.pos_of_ne_zero zero))
    exact edge_peak sub (ht sub)
  | @expand _ a r v top pos size eq =>
    have posp := Nat.lt_of_lt_of_le top.pos (edge_peak top.edge (ht top.edge))
    have bnd := peak_le A a A.last h
    obtain ⟨d,pv⟩ := p.pos _ posp bnd
    refine .expand a d top.edge.lt pv v pos size ?_
    intro x y xy le
    have move (c : α) (hc : p.col (peak B x y h) = some c) :=
      (eq.edges _ _ _).mp (peak_edge (p.nonzero hc))
    constructor
    · intro loc c hc
      have old := ((copy_local (G:=A) loc).mp (move c hc)).2.2
      exact p.may (edge_peak old (ht old)) (peak_le _ _ _ _) c hc
    intro cross
    by_cases zero : peak B x y h = 0
    · have no (z : α) (hz : (p.read B).label x y = some z) : False := by
        exact Nat.ne_of_gt (p.nonzero hz) zero
      exact ⟨fun z e => (no z e).elim, fun z e => (no z e).elim,
        Or.inr (fun z e => (no z e).elim)⟩
    have ed := (eq.edges _ _ _).mp (peak_edge (Nat.pos_of_ne_zero zero))
    obtain ⟨_, _, lt, src, dest⟩ := (copy_cross (G:=A) cross).mp ed
    have dj := Nat.lt_of_lt_of_le lt (edge_peak top.edge (ht top.edge))
    refine ⟨fun _ e => p.lower dj bnd e pv, p.may (edge_peak src (ht src)) (peak_le _ _ _ _), ?_⟩
    rcases dest with head|edge
    · exact Or.inl head
    exact Or.inr (p.may (edge_peak edge (ht edge)) (peak_le _ _ _ _))

theorem path (w : A.Path u B) (ht : A.Height h) : Trail D (p.read A) u := by
  induction w with
  | nil => exact .nil _
  | cons e _ ih => exact .step (p.lift e ht) (ih (e.height ht))

end Palette

theorem exact_clock (D : Table α) (z : MarkHeight D h) (m b t : Nat) :
    Deadline D (m+1) b t ↔ UnitStart.emptyWidth h m b t := by
  constructor
  · intro deadline
    obtain ⟨p⟩ := z.palette
    apply UnitStart.width_test.mp
    intro u B w fits
    exact deadline (p.read (clique h m)) (Nat.lt_succ_self _) u
      (p.path w (clique_height _ _)) fits
  intro done
  obtain ⟨s, bound⟩ := z.bounded
  exact stop_of_clock s bound done

end FiniteCopy.Permissions

#print axioms FiniteCopy.Permissions.deadline_zero
#print axioms FiniteCopy.Permissions.stop_of_clock
#print axioms FiniteCopy.Permissions.Palette.path
#print axioms FiniteCopy.Permissions.exact_clock

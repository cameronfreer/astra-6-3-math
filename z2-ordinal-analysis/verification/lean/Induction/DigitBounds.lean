import NetworkClock

/-!
Appendix G. Arbitrary nondecreasing budgets, including initial zeros.
Everything is conditional on a finite horizon. No assertion about
the existence of an empty time occurs in the proof.
-/

namespace FiniteCopy.Permissions
open Graph Matrix YesMetaZFC.BMS

variable {α : Type} {D : Table α} {G : Network α} {s : Scale D}
  {A B : Graph} {M : BMSArray} {h m i j t v : Nat} {u w : List Nat}
  {f : Nat → Nat}

def Under (f : Nat → Nat) (i : Nat) : List Nat → Prop
  | [] => True
  | j :: w => j ≤ f i ∧ Under f (i+1) w

def Rising (f : Nat → Nat) := ∀ ⦃i j⦄, i ≤ j → f i ≤ f j

def digits (f : Nat → Nat) (i : Nat) : Nat → List Nat
  | 0 => []
  | t+1 => f i :: digits f (i+1) t

theorem Under.shift (r : Rising f) (p : Under f i u) (le : i ≤ j) :
    Under f j u := by
  induction u generalizing i j with
  | nil => trivial
  | cons v u ih =>
    rw [Under] at p ⊢
    exact ⟨Nat.le_trans p.1 (r le), ih p.2 (Nat.succ_le_succ le)⟩

theorem Under.join (r : Rising f) (p : Under f i u) (q : Under f (i+u.length) w) :
    Under f i (u++w) := by
  induction u generalizing i with
  | nil => exact q
  | cons v u ih =>
    rw [Under] at p
    rw [List.cons_append, Under]
    exact ⟨p.1, ih p.2 (Under.shift r q (by rw [List.length_cons]; omega))⟩

theorem under_one_bound (r : Rising f) (p : Within v u) (le : v ≤ f i) :
    Under f i u := by
  induction u generalizing i with
  | nil => trivial
  | cons j u ih =>
    rw [Under]
    exact ⟨Nat.le_trans (p j List.mem_cons_self) le,
      ih (fun _ h => p _ (List.mem_cons_of_mem _ h))
        (Nat.le_trans le (r (Nat.le_succ _)))⟩

/-- Every request receives at least one native step. All digits of the
reply are at most the digit of the request, even before any time shift. -/
theorem Trail.native (play : Trail D G u) (p : Cover s G A)
    (forest : A.Forest) (ht : A.Height h) (r : Rising f) (bound : Under f i u) :
    ∃ B w, A.Path w B ∧ u.length ≤ w.length ∧ Under f i w := by
  induction play generalizing A i with
  | nil => exact ⟨A, [], .nil _, Nat.le_refl _, by trivial⟩
  | step st _ ih =>
    rw [Under] at bound
    obtain ⟨B, q, fo, hh, v, path, le, ne⟩ := p.reply forest ht st
    have pos := List.length_pos_iff.mpr ne
    obtain ⟨C, w, tail, len, ok⟩ := ih q fo hh bound.2
    exact ⟨C, v++w, path.append tail, by rw [List.length_cons, List.length_append]; omega,
      Under.join r (under_one_bound r le bound.1) (Under.shift r ok (by omega))⟩

theorem greedy_prefix (r : Rising f) (p : A.Initial B) (forest : B.Forest)
    (d : Exact B M) (done : Matrix.play M (digits f i t) = []) :
    ∀ (u : List Nat) (C : Graph), A.Path u C → Under f i u → u.length < t := by
  induction t generalizing i A B M with
  | zero => exact False.elim (d.shows.ne done)
  | succ t ih =>
    intro u C path fits
    cases path with
    | nil => exact Nat.zero_lt_succ _
    | @cons _ H _ v w step path =>
      rw [Under] at fits
      rw [digits, play_cons] at done
      obtain ⟨Q, ok, z, m|m⟩ := greedy_pair forest d.choose_spec.1 p step fits.1
      · have prev : Under f i (v::w) := by rw [Under]; exact fits
        have l := ih m ok z done _ C (.cons step path) (Under.shift r prev (Nat.le_succ i))
        exact Nat.lt_succ_of_lt l
      exact Nat.succ_lt_succ (ih m ok z done w C path fits.2)

theorem lift_budget (r : Rising f) (s : Scale D) (bound : ∀ c, s.weight c ≤ h)
    (l : G.last ≤ m) (p : Trail D G u) (fits : Under f i u)
    (done : Matrix.play (Matrix.play (seed (h+1)) [m]) (digits f i t) = []) : u.length < t := by
  have cv : Cover s G (clique h G.last) :=
    ⟨rfl, fun _ _ xy yl c _ => clique_edge.mpr ⟨xy, yl, bound c⟩⟩
  obtain ⟨C, w, path, len, ok⟩ := p.native cv (clique_forest _ _) (clique_height _ _) r fits
  have pre : (clique h G.last).Initial (clique h m) := by
    refine ⟨l, ?_⟩
    intro k x y yl
    have small : y ≤ G.last := yl
    rw [clique_edge, clique_edge]
    omega
  exact Nat.lt_of_le_of_lt len (greedy_prefix r pre (clique_forest _ _)
    (UnitStart.start h m) done w C path ok)


/-- Record the forced zero digit when the last column has no pivot. -/
theorem native_choice (d : Display A h M) (fo : A.Forest) (pos : 0 < A.last)
    (i : Nat) : ∃ B j, A.Native j B ∧ j ≤ i ∧ Exact B (expand M i) := by
  have del : A.Native 0 (A.truncate (A.last-1)) :=
    .delete (by unfold Graph.truncate; dsimp; omega) (truncate_initial _ (Nat.sub_le _ _))
  by_cases nz : 0 < i
  · by_cases haveEdge : ∃ x, A.Edge 1 x A.last
    · obtain ⟨x, e⟩ := haveEdge
      have top := selected_top d.colors (by decide : 0 < 1) e
      let a := A.parent (A.highest h)
      let t := A.last + (A.last-a)*i - 1
      have st : A.Native i (A.copy a (A.highest h) t) :=
        .expand top nz (show t+1 = A.last+(A.last-a)*i by unfold t; omega) (.refl _)
      exact ⟨_, i, st, Nat.le_refl _, d.native_exact fo st⟩
    have eq : expand M i = expand M 0 := by rw [expand,expand,d.none fo haveEdge,d.none fo haveEdge]
    rw [eq]
    exact ⟨_, 0, del, Nat.zero_le _, d.native_exact fo del⟩
  rw [show i = 0 by omega]
  exact ⟨_, 0, del, Nat.zero_le _, d.native_exact fo del⟩

theorem survive (d : Exact A M) (forest : A.Forest)
    (alive : Matrix.play M (digits f i t) ≠ []) :
    ∃ B w, A.Path w B ∧ w.length = t ∧ Under f i w := by
  induction t generalizing A M i with
  | zero => exact ⟨A, [], .nil _, rfl, by trivial⟩
  | succ t ih =>
    rw [digits,play_cons] at alive
    have wide : 0 < A.last := by
      apply Nat.pos_of_ne_zero
      intro eq
      exact alive (by rw [d.choose_spec.1.last forest eq, play_nil])
    obtain ⟨B, j, step, le, ex⟩ := native_choice d.choose_spec.1 forest wide (f i)
    obtain ⟨C, w, path, len, sub⟩ := ih ex (step.forest forest) alive
    exact ⟨C, j::w, .cons step path, by rw [List.length_cons, len],
      by rw [Under]; exact ⟨le, sub⟩⟩

theorem exact_schedule (D : Table α) (z : MarkHeight D h) (r : Rising f) (m i t : Nat) :
    (∀ G : Network α, G.last ≤ m → ∀ w, Trail D G w → Under f i w → w.length < t) ↔
    Matrix.play (Matrix.play (seed (h+1)) [m]) (digits f i t) = [] := by
  constructor
  · intro all
    apply Classical.byContradiction
    intro ne
    obtain ⟨p⟩ := z.palette
    obtain ⟨B, w, path, eq, small⟩ := survive (UnitStart.start h m) (clique_forest _ _) ne
    have l := all (p.read (clique h m)) (Nat.le_refl _) w (p.path path (clique_height _ _)) small
    exact (Nat.lt_irrefl t) (eq ▸ l)
  intro done G len u path bound
  obtain ⟨s, bnd⟩ := z.bounded
  exact lift_budget r s bnd len path bound done

end FiniteCopy.Permissions

#print axioms FiniteCopy.Permissions.Trail.native
#print axioms FiniteCopy.Permissions.greedy_prefix
#print axioms FiniteCopy.Permissions.survive
#print axioms FiniteCopy.Permissions.exact_schedule

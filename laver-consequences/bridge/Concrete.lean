import Tables
import Consequences.Projection
import Consequences.Schedule
import Consequences.Eventual

/-! Apply the abstract edge theorem in the smaller *actual* table. -/
namespace Consequences.Tables

open LaverLowerBounds.FiniteTable Rows Budget Game

variable (F : BinaryFamily) (m : Nat)

/-- Clipping the large action agrees everywhere with totalizing the smaller one. -/
theorem clip_eq {n : Nat} (hn : n ≤ m) (P x : Nat) :
    (rows F m).clip n P x = (rows F n).act P x := by
  by_cases h : x < n
  · rw [Rows.clip, ite_eq_left h, read F m P x (by omega), read F n P x (by omega),
      Tables.project F m n P x hn]
  rw [Rows.clip, ite_eq_right h]
  by_cases hx : x ≤ n
  · rw [read F n P x hx]
    have := act_le F n P x
    have := le_act F n P x hx
    omega
  exact (ite_eq_right hx).symm

theorem edge_of_project {n d : Nat} {A B : Col} (hn : n ≤ m)
    (e : (Rows.project (cutoff F m) hn).Edge d A B) : (rows F n).Edge d A B := by
  refine ⟨⟨e.src.inc, e.src.top⟩, ⟨e.dst.inc, e.dst.top⟩, e.sep, ?_⟩
  intro i hi
  obtain ⟨P, hp, align, up⟩ := e.witness i hi
  obtain ⟨an, am⟩ := Nat.le_min.mp hp
  refine ⟨P, ?_, ?_, ?_⟩
  · exact (le_signature n P _ an).mpr ((le_signature m P _ (Nat.le_trans an hn)).mp am)
  · intro j hj
    exact (clip_eq F m hn P (A j)).symm.trans (align j hj)
  · exact Nat.le_trans (Nat.le_of_eq (clip_eq F m hn P (B i)).symm) up

theorem q_edge (k r : Nat) (q : QAt F m k) (hk : 4 ^ r * 4 < k) (s : Squares F m r) :
    ∃ A B, (rows F (m-1)).Edge (edgeHeight (baseLength r)) A B := by
  obtain ⟨O, _, L, ⟨E⟩⟩ := q_inputs F m k r q hk s
  obtain ⟨A, B, e⟩ := projected (cutoff F m) O L E
  exact ⟨A, B, edge_of_project F m (Nat.sub_le m 1) e⟩

theorem q_adaptive (k r : Nat) (q : QAt F m k) (hk : 4 ^ r * 4 < k) (s : Squares F m r)
    {R : Type} (Q : Requests R)
    (localRules : ∀ B, ∃ I : Interpretation Q (tower (height (baseLength r))) (m-1),
      Starts (rows F (m-1)) B I) :
    let L := tower (height (baseLength r))
    X L < m-1 ∧ Win Q (m-1) (X L) [] (X L) := by
  obtain ⟨A, B, e⟩ := q_edge F m k r q hk s
  obtain ⟨I, start⟩ := localRules A
  exact adaptive r e I start

/-- For the initial scale no square products are required. -/
theorem q5_edge (q : QAt F m 5) :
    ∃ A B, (rows F (m-1)).Edge (edgeHeight (baseLength 0)) A B := by
  refine q_edge F m 5 0 q (by decide) ?_
  intro i E fits
  have : 4 ≤ E := Nat.pow_le_pow_right (by decide : 0 < 4) (Nat.two_pow_pos i)
  rw [Nat.pow_zero] at fits
  omega

theorem q5_adaptive (q : QAt F m 5) {R : Type} (Q : Requests R)
    (localRules : ∀ B, ∃ I : Interpretation Q (tower (height (baseLength 0))) (m-1),
      Starts (rows F (m-1)) B I) :
    let L := tower (height (baseLength 0))
    X L < m-1 ∧ Win Q (m-1) (X L) [] (X L) := by
  obtain ⟨A, B, e⟩ := q5_edge F m q
  obtain ⟨I, start⟩ := localRules A
  exact adaptive 0 e I start

open Game.Conditional in
theorem q_interval (k r : Nat) (q : QAt F m k) (hk : 4 ^ r * 4 < k) (s : Squares F m r)
    {R : Type} (Q : Requests R) (S : Premises R)
    (rules : ∀ B, ∃ I : Local Q S (tower (height (baseLength r))) (m-1),
      Conditional.Starts (rows F (m-1)) B I)
    (A : List (Ask R)) (D : List R) (c : R → Nat → Nat)
    (h : Costs Q S D c) (r0 : R) (succ : Successor Q S r0)
    (tail : Ask R → Nat → Prop)
    (meaning : ∀ a ∈ A, Q.tests a.1 = 1 ∧
      ∀ v z, (∀ x ∈ v, x < z) → Q.matrix a.1 a.2 v [z] → tail a z) :
    let L := tower (height (baseLength r))
    (∀ a ∈ A, Legal Q (X L) a) → A.length ≤ (L+1) * 2^(L+1) →
    ∃ M, X L ≤ M ∧ M < endpoint (envelope D c) M L ∧ endpoint (envelope D c) M L < m-1 ∧
      ∀ a ∈ A, Genuine S a.1 → ∀ z, M < z → z ≤ endpoint (envelope D c) M L → tail a z := by
  intro L legal count
  obtain ⟨B, Y, edge⟩ := q_edge F m k r q hk s
  obtain ⟨I, start⟩ := rules B
  obtain ⟨hp, w⟩ := Conditional.adaptive r edge I start
  have big : 4096 ≤ L := large_L (height_min (base_min r))
  exact theorem12 w hp A legal h succ (by change 0 < L; omega) (schedule_cost big count) tail meaning

theorem exponent_exists (n : Nat) : ∃ k, (F n).FirstZero 1 (2^k) := by
  obtain ⟨p, hp⟩ := (F n).exists_firstZero 1
  obtain ⟨k, _, eq⟩ := period_is_power_two F n 1 p hp
  exact ⟨k, eq ▸ hp⟩

noncomputable def exponent (n : Nat) := Classical.choose (exponent_exists F n)

theorem period_eq (n p : Nat) (hp : (F n).FirstZero 1 p) : p = 2 ^ exponent F n := by
  have spec : (F n).FirstZero 1 (2 ^ exponent F n) := Classical.choose_spec (exponent_exists F n)
  exact Nat.le_antisymm ((F n).firstZero_le_of_zero hp spec.1 spec.2.1)
    ((F n).firstZero_le_of_zero spec hp.1 hp.2.1)

theorem period_color (bare : Hindman.Bare)
    (growth : BoundedOutput (exponent F) (fun k ↦ Hindman.ordinary (2^k))) :
    ∃ M, ∀ n, M ≤ n → ∀ p, (F n).FirstZero 1 p → Hindman.target p n := by
  obtain ⟨M, large⟩ := Hindman.corollary17 bare (exponent F) (fun k ↦ 2^k)
    Nat.two_pow_pos growth
  exact ⟨M, fun n h p hp ↦ by rw [period_eq F n p hp]; exact large n h⟩

#print axioms q5_edge
#print axioms q5_adaptive
#print axioms q_edge
#print axioms q_adaptive
#print axioms q_interval
#print axioms period_color

end Consequences.Tables

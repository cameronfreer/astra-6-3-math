import Midpoint

namespace Laver.Dynamics.Diagonal
open Words Gamma11 Gamma11.Backward

private theorem repeat_run (w a n : Nat) (fit : a ≤ n) :
    repeatBits w n (2^a-1) = 2^(a*w)-1 := by
  induction a generalizing n with
  | zero => simp [repeatBits_zero]
  | succ a ih =>
    cases n with
    | zero => omega
    | succ n =>
      have pos := Nat.two_pow_pos a
      have weight := Nat.two_pow_pos (a*w)
      rw [Nat.pow_succ 2 a,repeatBits,ite_eq_right (by omega : (2^a*2-1)%2≠0),
        show (2^a*2-1)/2=2^a-1 by omega,ih n (by omega),Nat.succ_mul,Nat.pow_add]
      rw [Nat.mul_sub, Nat.mul_one, Nat.mul_comm (2^w)]
      have bound : 2^w ≤ 2^(a*w)*2^w := by
        simpa only [Nat.one_mul] using Nat.mul_le_mul_right (2^w) weight
      have := Nat.two_pow_pos w
      omega

private theorem square_entry {b : Nat} (e : Nat) (hb : b = 2^(2^e))
    (x : Nat) (small : x < 2^b) :
    table (b*b+1) (2^b-2) x = repeatBits b b x := by
  cases x with
  | zero => rw [repeatBits_zero,zero_iff]; exact Nat.dvd_zero _
  | succ x =>
    have width : 2 ≤ b := hb ▸ Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.two_pow_pos e)
    have sq := Nat.mul_le_mul_left b width
    rw [Nat.mul_two] at sq
    rw [← tables_agree]
    exact native_stretch_prefix ⟨_,hb⟩ width
      (by subst b; exact double_width_bridges e _ (by omega)) x small

private theorem scale_comp {a b : Nat} (e : Nat) (hb : b = 2^(2^e))
    (pos : 0 < a) (fit : a ≤ b) :
    comp (b*b+1) (2^b-2) (2^a-2) = 2^(b*a)-2 := by
  have p : 2 ≤ 2^a := Nat.pow_le_pow_right (by decide : 0 < 2) pos
  have le := Nat.pow_le_pow_right (by decide : 0 < 2) fit
  have entry := square_entry e hb (2^a-1) (by omega)
  rw [repeat_run b a b fit,Nat.mul_comm a] at entry
  have big := Nat.pow_lt_pow_right (by decide : 1 < 2)
    (Nat.lt_succ_of_le (Nat.mul_le_mul_left b fit))
  have lo : 2 ≤ 2^(b*a) := Nat.pow_le_pow_right (by decide : 0 < 2)
    (Nat.mul_pos (by omega) pos)
  rw [comp,show 2^a-2+1 = 2^a-1 by omega,entry,
    show 2^(b*a)-1+(2^(b*b+1)-1) = 2^(b*a)-2+2^(b*b+1) by omega,
    Nat.add_mod_right,Nat.mod_eq_of_lt (by omega)]

private theorem project {m n : Nat} (h : m ≤ n) (a i : Nat) :
    act m a i = min m (act n a i) := by
  rw [← action_agree,← action_agree,act_at_smaller_degree tables h]

private theorem scale_step {a b i : Nat} (e : Nat) (hb : b = 2^(2^e))
    (pos : 0 < a) (fit : 256*a ≤ b) (hi : i ≤ 256)
    (ih : act (256*a+1) (2^a-2) i = a*i) :
    act (256*(b*a)+1) (2^(b*a)-2) i = b*a*i := by
  have ab : a ≤ b := by omega
  have ai : a*i ≤ 256*a := by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right a hi
  have cap : 256*(b*a) ≤ b*b := by
    rw [Nat.mul_left_comm]
    exact Nat.mul_le_mul_left b fit
  have small : 256*a ≤ 256*(b*a) :=
    Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_left a (by omega))
  rw [project (Nat.succ_le_succ (Nat.le_trans small cap))] at ih
  have hit : act ((b*b).succ) (2^a-2) i = a*i := by omega
  rw [project (Nat.succ_le_succ cap),← scale_comp e hb pos ab,act_comp,hit,
    scaling e hb (Nat.lt_succ_self _) (Nat.le_trans ai fit),← Nat.mul_assoc b a i]
  apply Nat.min_eq_right
  rw [Nat.mul_comm 256]
  exact Nat.le_succ_of_le (Nat.mul_le_mul_left _ hi)

/-- Split off the largest dyadic summand of the exponent at each step. -/
private theorem scale_induction (P : Nat → Prop) (base : P 1)
    (step : ∀ {a b : Nat} (e : Nat), b = 2^(2^e) → 0 < a → 256*a ≤ b → P a → P (b*a))
    (s : Nat) : P (256^s) := by
  induction s using Nat.strongRecOn with
  | ind s ih =>
    by_cases zero : s = 0
    · subst s
      exact base
    let f := 2^s.log2
    have low : f ≤ s := Nat.log2_self_le zero
    have high : s < f*2 := by simpa only [Nat.pow_succ] using Nat.lt_log2_self (n := s)
    have dyadic : 256^f = 2^(2^(3+s.log2)) := by
      rw [Nat.pow_add,Nat.pow_mul]
    have fit : 256*256^(s-f) ≤ 256^f := by
      rw [Nat.mul_comm,← Nat.pow_succ]
      exact Nat.pow_le_pow_right (by decide) (by omega)
    rw [show 256^s = 256^f*256^(s-f) by rw [← Nat.pow_add,Nat.add_sub_of_le low]]
    exact step _ dyadic (Nat.pow_pos (by decide)) fit (ih (s-f) (by omega))

theorem wide_scale (s i : Nat) (hi : i ≤ 256) :
    act (256*256^s+1) (2^(256^s)-2) i = 256^s*i := by
  refine scale_induction (fun a ↦ act (256*a+1) (2^a-2) i = a*i) ?_ ?_ s
  · rw [Nat.one_mul]
    exact act_zero (by omega)
  · exact fun e hb pos fit ↦ scale_step e hb pos fit hi

private theorem repeat_split (b a n x y : Nat) (fit : a ≤ n) (low : x < 2^a) :
    repeatBits b n (x + 2^a*y) =
      repeatBits b a x + 2^(a*b)*repeatBits b (n-a) y := by
  induction a generalizing n x with
  | zero =>
    have : x = 0 := by omega
    simp [this,repeatBits]
  | succ a ih =>
    cases n with
    | zero => omega
    | succ n =>
      rw [Nat.pow_succ] at low
      rw [Nat.pow_succ,Nat.mul_right_comm _ 2 y,repeatBits,Nat.add_mul_mod_self_right,
        Nat.add_mul_div_right _ _ (by decide),ih n (x/2) (by omega) (by omega),
        repeatBits,Nat.mul_add,← Nat.add_assoc,← Nat.mul_assoc (2^b),
        ← Nat.pow_add,Nat.succ_mul,Nat.add_comm b,Nat.succ_sub_succ]

private theorem repeat_comp (b a n k i : Nat) (fit : k*a ≤ n) :
    repeatBits b n (repeatBits a k i) = repeatBits (b*a) k i := by
  induction k generalizing i n with
  | zero => simp [repeatBits,repeatBits_zero]
  | succ k ih =>
    rw [Nat.succ_mul] at fit
    have low : (if i%2=0 then 0 else 2^a-1) < 2^a := by
      have := Nat.two_pow_pos a
      split <;> omega
    rw [repeatBits,repeat_split b a _ _ _ (by omega) low, ih (n-a) (i/2) (by omega),
      repeatBits,Nat.mul_comm a b]
    split
    · rw [repeatBits_zero]
    · rw [repeatBits_last,Nat.mul_comm a b]

private theorem repeat_unit (k i : Nat) (fit : i < 2^k) : repeatBits 1 k i = i := by
  induction k generalizing i with
  | zero => rw [repeatBits]; omega
  | succ k ih =>
    rw [Nat.pow_succ] at fit
    rw [repeatBits, ih (i/2) (by omega)]
    split <;> omega

private theorem repeat_step {a b i : Nat} (e : Nat) (hb : b = 2^(2^e))
    (pos : 0 < a) (fit : 256*a ≤ b)
    (ih : table (256*a) (2^a-2) i = repeatBits a 256 i) :
    table (256*(b*a)) (2^(b*a)-2) i = repeatBits (b*a) 256 i := by
  let d := 256*(b*a)
  have cap : d ≤ b*b+1 := by
    unfold d
    rw [Nat.mul_left_comm]
    exact Nat.le_succ_of_le (Nat.mul_le_mul_left b fit)
  have small : 256*a ≤ d := Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_left a (by omega))
  have zero : table d (2^b-2) (2^(256*a)) = 0 := by
    rw [zero_iff,← v_table cap]
    change d ≤ act (b*b+1) (2^b-2) (256*a)
    rw [scaling e hb (Nat.lt_succ_self _) fit]
    exact Nat.le_of_eq (Nat.mul_left_comm 256 b a)
  have reduce (x : Nat) : table d (2^b-2) x = table d (2^b-2) (x % 2^(256*a)) := by
    rw [← tables_agree] at zero ⊢
    exact (tables d).reduce_period zero x
  have bound := Nat.lt_of_lt_of_le (repeatBits_lt a 256 i)
    (Nat.pow_le_pow_right (by decide : 0 < 2) fit)
  rw [← Laver.project cap,← scale_comp e hb pos (by omega),comp_table,
    Laver.project cap,reduce,Laver.project (Nat.le_trans small cap),ih,← Laver.project cap,
    square_entry e hb _ bound,repeat_comp b a b 256 i fit,
    Nat.mod_eq_of_lt (repeatBits_lt (b*a) 256 i)]

theorem wide_repeat (s i : Nat) (fit : i < 2^256) :
    table (256*256^s) (2^(256^s)-2) i = Gamma11.repeatBits (256^s) 256 i := by
  refine scale_induction (fun a ↦ table (256*a) (2^a-2) i = repeatBits a 256 i) ?_ ?_ s
  · rw [repeat_unit _ _ fit,Nat.mul_one]
    exact (table_zero 256 i).trans (Nat.mod_eq_of_lt fit)
  · exact fun e hb pos room ↦ repeat_step e hb pos room

end Laver.Dynamics.Diagonal

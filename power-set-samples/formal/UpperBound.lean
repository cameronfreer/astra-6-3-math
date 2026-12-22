import FiniteSets
import ArithmeticStrength

/-! **The natural numbers of every model of ZFC satisfy both schemes.** So the
arithmetic consequences of the schemes over Peano arithmetic are exactly the
arithmetic theorems of ZFC, in terms of models. -/

open Classical

set_option linter.unusedSectionVars false

namespace Samples
open Existence (T)

namespace Uni
variable {M : Type u} [Uni M]

/-- The least ordinal that is not a number. -/
theorem exists_om (M : Type u) [Uni M] : ∃ W : Od M, ∀ x, x ε W.1 ↔ Num Uni.mem x := by
  obtain ⟨w, ⟨z, zw, hz⟩, hw⟩ := (axm (M := M)).infinity
  obtain ⟨W, hW⟩ := sep (cl_num (M := M)) w
  have h : ∀ x, x ε W ↔ Num Uni.mem x := fun x => (hW x).trans (and_iff_right_of_imp (num_ind (P := fun x => x ε w) (by show Cl _; cl)
    (fun z' h => axm.zero_unique hz h ▸ zw) (fun x y _ hx s => by
      obtain ⟨y', h, s'⟩ := hw x hx
      exact axm.succ_unique (mem := Uni.mem) s' s ▸ h) x))
  exact ⟨⟨W, fun y hy z hz => (h z).2 (num_mem y ((h y).1 hy) z hz), fun y hy => (num_ord y ((h y).1 hy)).1⟩, h⟩

/-- Numbers precede the other ordinals. -/
theorem num_lt {x y : M} (hx : Num Uni.mem x) (oy : IsOrd y) (hy : ¬Num Uni.mem y) : x ε y := by
  rcases tri (num_ord x hx) oy with h | h | h
  · exact h
  · exact absurd (h ▸ hx) hy
  · exact absurd (num_mem x hx y h) hy

/-- A finite sample of ordinals. It has the first `n` numbers, and at most `n`
other members, among them the least one. -/
structure St (W : Od M) where
  D : M
  n : Om M
  U : M
  e : M
  m : Om M
  α : Od M
  fo : FO D
  mem : ∀ x, x ε D ↔ x ε n.1 ∨ x ε U
  non : ∀ x, x ε U → ¬Num Uni.mem x
  om : W.1 ε U
  lt : ∀ x, x ε U → x ε α.1
  en : En U α.1 m.1 e
  le : m ≤ n

theorem St.low {W : Od M} (s : St W) (k : Om M) : k.1 ε s.D ↔ k < s.n :=
  (s.mem k.1).trans (or_iff_left fun h => s.non _ h k.2)

theorem St.make {W : Od M} {U : M} (fU : FO U) (non : ∀ x, x ε U → ¬Num Uni.mem x) (om : W.1 ε U) :
    ∃ (m : Om M) (e : M) (α : Od M), (∀ x, x ε U → x ε α.1) ∧ En U α.1 m.1 e ∧
      ∀ n, m ≤ n → ∃ s : St W, s.n = n ∧ s.U = U := by
  obtain ⟨α, hα⟩ := sup U
  obtain ⟨m, e, en⟩ := fU.enum α
  have l : ∀ x, x ε U → x ε α.1 := fun x hx => hα ⟨x, fU.2 x hx⟩ hx
  refine ⟨m, e, α, l, en, fun n h => ?_⟩
  obtain ⟨D, hD⟩ := ex_un2 n.1 U
  have fn : FO n.1 := ⟨fi_num _ n.2, fun x hx => num_ord x (num_mem _ n.2 x hx)⟩
  exact ⟨⟨D, n, U, e, m, α, fn.un fU hD, hD, non, om, l, en, h⟩, rfl, rfl⟩

theorem St.start {W : Od M} (hW : ∀ x, x ε W.1 ↔ Num Uni.mem x) (n : Om M) (hn : 0 < n) : ∃ s : St W, s.n = n := by
  obtain ⟨U, fU, hU⟩ := FO.one W
  obtain ⟨m, e, α, _, en, h⟩ := St.make (W := W) fU (fun x hx k => irr W.1 (by
    rw [(hU x).1 hx] at k; exact (hW _).2 k)) ((hU _).2 rfl)
  obtain ⟨s, k, _⟩ := h n (by
    refine le_trans ?_ (Peano.one_le.2 hn.ne')
    by_contra l
    obtain ⟨u, hu⟩ := en.1 (1 : Om M).1 (not_le.1 l)
    obtain ⟨v, hv⟩ := en.1 (0 : Om M).1 (zero_lt_one.trans (not_le.1 l) : (0 : Om M) < m)
    have e1 := (hU u).1 (en.2.2.1 _ _ hu).2.1
    have e2 := (hU v).1 (en.2.2.1 _ _ hv).2.1
    have := (en.2.2.2 _ _ _ _ hv hu).1 (zero_lt_one : (0 : Om M) < 1)
    rw [e1, e2] at this
    exact irr _ this)
  exact ⟨s, k⟩

/-- The next sample can have any large enough size. -/
theorem St.next {W : Od M} (s : St W) {E : M → M → Prop} {R : ℕ}
    (good : ∀ D, FO D → ∃ Q, FO Q ∧ ∀ D', (∀ y, y ε Q → y ε D') →
      Good (fun x y : Od M => E x.1 y.1) R (fun x => x.1 ε D) fun x => x.1 ε D') :
    ∃ b, ∀ n, b < n → ∃ s' : St W, s'.n = n ∧ s.n < n ∧ (∀ x, x ε s.D → x ε s'.D) ∧
      Good (fun x y : Od M => E x.1 y.1) R (fun x => x.1 ε s.D) fun x => x.1 ε s'.D := by
  obtain ⟨Q, fQ, hQ⟩ := good s.D s.fo
  obtain ⟨V, hV⟩ := ex_un2 s.D Q
  have fV := s.fo.un fQ hV
  obtain ⟨U, hU⟩ := sep (P := fun x => ¬Num Uni.mem x) (by show Cl _; cl) V
  obtain ⟨b, hb⟩ := fV.1.bound
  obtain ⟨m, e, α, _, _, h⟩ := St.make (W := W) (fV.sub fun y hy => ((hU y).1 hy).1) (fun x hx => ((hU x).1 hx).2)
    ((hU _).2 ⟨(hV _).2 (.inl ((s.mem _).2 (.inr s.om))), s.non _ s.om⟩)
  refine ⟨max s.n (max b m), fun n hn => ?_⟩
  obtain ⟨s', rfl, hs⟩ := h n (((le_max_right _ _).trans (le_max_right _ _)).trans hn.le)
  have sub : ∀ x, x ε V → x ε s'.D := fun x hx => by
    by_cases k : Num Uni.mem x
    · exact (s'.low ⟨x, k⟩).2 ((hb ⟨x, k⟩ hx).trans (((le_max_left _ _).trans (le_max_right _ _)).trans_lt hn))
    · exact (s'.mem x).2 (.inr (hs ▸ (hU x).2 ⟨hx, k⟩))
  exact ⟨s', rfl, (le_max_left _ _).trans_lt hn, fun x hx => sub x ((hV x).2 (.inl hx)),
    hQ _ fun y hy => sub y ((hV y).2 (.inr hy))⟩

/-- The number of an ordinal in the last sample. -/
def Rl {W : Od M} (t : St W) (x y : M) : Prop := (∃ k, (Num Uni.mem k ∧ k ε t.n.1) ∧ IsSucc Uni.mem k x ∧ y = k) ∨
  ∃ k, Num Uni.mem k ∧ IsAdd Uni.mem (t.n + 1).1 k x ∧ OnPair Uni.mem t.e k y

section
variable {W : Od M} (hW : ∀ x, x ε W.1 ↔ Num Uni.mem x) (t : St W)

theorem cl_rl : C2 (Rl t) := by show Cl _; unfold Rl; cl

theorem rl_iff (x : Om M) (y : M) : Rl t x.1 y ↔ (∃ k : Om M, k < t.n ∧ x = k + 1 ∧ y = k.1) ∨ ∃ k : Om M, x = t.n + 1 + k ∧ OnPair Uni.mem t.e k.1 y := by
  have a : ∀ {k : Om M}, IsAdd Uni.mem (t.n+1).1 k.1 x.1 ↔ x = t.n + 1 + k := Om.add_spec.trans Subtype.ext_iff.symm
  have b : ∀ {k : Om M}, IsSucc Uni.mem k.1 x.1 ↔ x = k + 1 := fun {k} => by
    rw [← Om.s_eq]; exact ⟨Om.eq_succ, fun h => h ▸ k.succ_spec⟩
  refine or_congr ⟨?_, ?_⟩ ⟨?_, ?_⟩
  · rintro ⟨k, ⟨hk, l⟩, s, e⟩; exact ⟨⟨k, hk⟩, l, b.1 s, e⟩
  · rintro ⟨k, l, s, e⟩; exact ⟨k.1, ⟨k.2, l⟩, b.2 s, e⟩
  · rintro ⟨k, hk, s, e⟩; exact ⟨⟨k, hk⟩, a.1 s, e⟩
  · rintro ⟨k, s, e⟩; exact ⟨k.1, k.2, a.2 s, e⟩

theorem en_mem {k : Om M} {y : M} (h : OnPair Uni.mem t.e k.1 y) : k < t.m ∧ y ε t.U :=
  let h := t.en.2.2.1 _ _ h; ⟨h.1, h.2.1⟩
theorem rl_mem {x : Om M} {y : M} (h : Rl t x.1 y) : (y ε t.D ∧ IsOrd y) ∧ 1 ≤ x ∧ x ≤ 2 * t.n := by
  have o : y ε t.D → y ε t.D ∧ IsOrd y := fun h => ⟨h, t.fo.2 y h⟩
  rcases (rl_iff t x y).1 h with ⟨k, l, rfl, rfl⟩ | ⟨k, rfl, p⟩
  · exact ⟨o ((t.low k).2 l), le_add_self, (Peano.succ_le l).trans (by rw [two_mul]; exact le_self_add)⟩
  · obtain ⟨h1, h2⟩ := en_mem t p
    refine ⟨o ((t.mem y).2 (.inr h2)), le_add_self.trans le_self_add, ?_⟩
    rw [two_mul, add_assoc]
    exact add_le_add_right (by rw [add_comm]; exact Peano.succ_le (h1.trans_le t.le)) _

theorem rl_mono {x x' : Om M} {y y' : M} (h : Rl t x.1 y) (h' : Rl t x'.1 y') : x < x' ↔ y ε y' := by
  have o := (rl_mem t h).1.2
  have o' := (rl_mem t h').1.2
  rcases (rl_iff t x y).1 h with ⟨k, l, rfl, rfl⟩ | ⟨k, rfl, p⟩ <;> rcases (rl_iff t x' y').1 h' with ⟨k', l', rfl, rfl⟩ | ⟨k', rfl, p'⟩
  · rw [add_lt_add_iff_right]; exact Iff.rfl
  · refine iff_of_true (lt_of_lt_of_le ?_ le_self_add) (num_lt k.2 o' (t.non _ (en_mem t p').2))
    exact (add_lt_add_iff_right 1).2 l
  · refine iff_of_false (not_lt.2 (le_trans ?_ le_self_add)) fun r => t.non _ (en_mem t p).2 (num_mem _ k'.2 _ r)
    exact (add_le_add_iff_right 1).2 l'.le
  · rw [add_lt_add_iff_left]; exact t.en.2.2.2 _ _ _ _ p p'
theorem rl_fun {x : Om M} {y y' : M} (h : Rl t x.1 y) (h' : Rl t x.1 y') : y = y' := by
  rcases tri (rl_mem t h).1.2 (rl_mem t h').1.2 with r | r | r
  · exact absurd ((rl_mono t h h').2 r) (lt_irrefl _)
  · exact r
  · exact absurd ((rl_mono t h' h).2 r) (lt_irrefl _)
theorem rl_surj {y : M} (h : y ε t.D) : ∃ x : Om M, Rl t x.1 y := by
  rcases (t.mem y).1 h with h | h
  · exact ⟨⟨y, num_mem _ t.n.2 y h⟩ + 1, (rl_iff t _ y).2 (.inl ⟨⟨y, num_mem _ t.n.2 y h⟩, h, rfl, rfl⟩)⟩
  · obtain ⟨k, hk⟩ := t.en.2.1 y h (t.lt y h)
    let k' : Om M := ⟨k, num_mem _ t.m.2 k (t.en.2.2.1 _ _ hk).1⟩
    exact ⟨t.n + 1 + k', (rl_iff t _ y).2 (.inr ⟨k', rfl, hk⟩)⟩
include hW in
theorem rl_first : OnPair Uni.mem t.e (0 : Om M).1 W.1 := by
  obtain ⟨k, hk⟩ := t.en.2.1 W.1 t.om (t.lt _ t.om)
  have nk : Num Uni.mem k := num_mem _ t.m.2 k (t.en.2.2.1 _ _ hk).1
  let k' : Om M := ⟨k, nk⟩
  have hk : OnPair Uni.mem t.e k'.1 W.1 := hk
  rcases eq_or_lt_of_le (zero_le : 0 ≤ k') with h | p
  · rw [h]; exact hk
  · obtain ⟨u, hu⟩ := t.en.1 (0 : Om M).1 (p.trans (en_mem t hk).1 : (0 : Om M) < t.m)
    have := (t.en.2.2.2 _ _ _ _ hu hk).1 p
    exact absurd ((hW u).1 this) (t.non _ (en_mem t hu).2)
end

/-! ### The list -/

/-- Samples up to `j`, each answering the requests of the one before. -/
def Ch {W : Od M} (E : M → M → Prop) (d j : ℕ) (s : ℕ → St W) : Prop := ∀ i < j, (s i).n < (s (i+1)).n ∧
  (∀ x, x ε (s i).D → x ε (s (i+1)).D) ∧
  Good (fun x y : Od M => E x.1 y.1) d (fun x => x.1 ε (s i).D) fun x => x.1 ε (s (i+1)).D

theorem exists_ilist {W : Od M} (hW : ∀ x, x ε W.1 ↔ Num Uni.mem x) {E : M → M → Prop} (hE : C2 E)
    (low : ∀ (t : Od M) (x : M), E t.1 x → x ε t.1) {d : ℕ} {s : ℕ → St W} (pos : 0 < (s 0).n) (h : Ch E d d s) (m : ℕ) :
    ∃ C : IList (Om M) d, C.Passes m ∧ ∀ i, C.n i = (s i).n := by
  let t := s d
  have sub : ∀ {i}, i ≤ d → ∀ x, x ε (s i).D → x ε t.D := by
    intro i hi
    induction hi using Nat.decreasingInduction with
    | self => exact fun _ hx => hx
    | of_succ i hi ih => exact fun x hx => ih x ((h i hi).2.1 x hx)
  have le : ∀ {i}, i ≤ d → (s i).n ≤ t.n := by
    intro i hi
    induction hi using Nat.decreasingInduction with
    | self => exact le_rfl
    | of_succ i hi ih => exact (h i hi).1.le.trans ih
  have hR := cl_rl t
  let C : IList (Om M) d :=
    { n := fun i => (s i).n
      pos := pos
      grow := fun hi => (h _ hi).1
      Up := fun i x => ∃ k : Om M, ∃ u, x = t.n + 1 + k ∧ OnPair Uni.mem t.e k.1 u ∧ u ε (s i).D
      up := fun {i x} ⟨k, u, e, p, _⟩ => ⟨by rw [e, add_assoc]; exact lt_add_of_pos_right _ (one_pos.trans_le le_self_add),
        (rl_mem t ((rl_iff t x u).2 (.inr ⟨k, e, p⟩))).2.2⟩
      up_mono := fun {i x} hi ⟨k, u, e, p, q⟩ => ⟨k, u, e, p, (h i hi).2.1 u q⟩
      up_first := ⟨0, W.1, (add_zero _).symm, rl_first hW t, ((s 0).mem _).2 (.inr (s 0).om)⟩
      def_up := fun i => by
        have e : ∀ x : Om M, (∃ k u, Num Uni.mem k ∧ IsAdd Uni.mem (t.n+1).1 k x.1 ∧ OnPair Uni.mem t.e k u ∧ u ε (s i).D) ↔
            ∃ k : Om M, ∃ u, x = t.n + 1 + k ∧ OnPair Uni.mem t.e k.1 u ∧ u ε (s i).D := fun x =>
          ⟨fun ⟨k, u, hk, a, r⟩ => ⟨⟨k, hk⟩, u, Subtype.ext (Om.add_spec (y := ⟨k, hk⟩).1 a), r⟩,
            fun ⟨k, u, a, r⟩ => ⟨k.1, u, k.2, Om.add_spec.2 (congrArg Subtype.val a), r⟩⟩
        have := Om.d1_of_cl (P := fun x => ∃ k u, Num Uni.mem k ∧ IsAdd Uni.mem (t.n+1).1 k x ∧ OnPair Uni.mem t.e k u ∧ u ε (s i).D)
          (by show Cl _; cl) (2 * t.n) fun x hx => by
            obtain ⟨k, u, a, p, _⟩ := (e x).1 hx
            exact (rl_mem t ((rl_iff t x u).2 (.inr ⟨k, a, p⟩))).2.2
        exact Dfn.iff this fun v => e (v 0)
      E := fun x y => ∃ x' y', Rl t x.1 x' ∧ Rl t y.1 y' ∧ E x' y'
      E_lt := fun {x y} ⟨x', y', hx, hy, r⟩ => ⟨(rl_mem t hy).2.1, (rl_mono t hy hx).2 (low ⟨x', (rl_mem t hx).1.2⟩ y' r)⟩
      def_E := Om.d2_of_cl (P := fun x y => ∃ x' y', Rl t x x' ∧ Rl t y y' ∧ E x' y') (by show Cl _; cl) (2 * t.n)
        fun x y ⟨x', y', hx, hy, _⟩ => ⟨(rl_mem t hx).2.2, (rl_mem t hy).2.2⟩ }
  have D_iff : ∀ {i}, i ≤ d → ∀ x, C.D i x ↔ ∃ y, Rl t x.1 y ∧ y ε (s i).D := by
    intro i hi x
    unfold IList.D
    rw [min_eq_left hi]
    constructor
    · rintro (⟨h1, h2⟩ | ⟨k, u, a, p, q⟩)
      · obtain ⟨k, rfl⟩ := (Peano.zero_or_succ x).resolve_left (Peano.one_le.1 h1)
        have l : k < (s i).n := Peano.succ_le_iff.1 h2
        exact ⟨k.1, (rl_iff t _ _).2 (.inl ⟨k, l.trans_le (le hi), rfl, rfl⟩), ((s i).low k).2 l⟩
      · exact ⟨u, (rl_iff t _ _).2 (.inr ⟨k, a, p⟩), q⟩
    · rintro ⟨y, r, hy⟩
      rcases (rl_iff t _ _).1 r with ⟨k, l, rfl, rfl⟩ | ⟨k, a, p⟩
      · exact .inl ⟨le_add_self, Peano.succ_le (((s i).low k).1 hy)⟩
      · exact .inr ⟨k, y, a, p, hy⟩
  let φ (x : Om M) : Od M := if h : ∃ y : Od M, Rl t x.1 y.1 then h.choose else W
  have φ_spec : ∀ {x : Om M} {y}, Rl t x.1 y → (φ x).1 = y := fun {x y} r => by
    have q : ∃ y : Od M, Rl t x.1 y.1 := ⟨⟨y, (rl_mem t r).1.2⟩, r⟩
    have e : φ x = q.choose := dite_eq_left q
    rw [e]; exact rl_fun t q.choose_spec r
  have φ_rl : ∀ {x : Om M}, C.D d x → Rl t x.1 (φ x).1 := fun {x} hx => by
    obtain ⟨y, r, _⟩ := (D_iff le_rfl x).1 hx
    rw [φ_spec r]; exact r
  let sh : Shadow C (Od M) :=
    { E := fun x y => E x.1 y.1
      S := fun i x => x.1 ε (s i).D
      φ := φ
      mem := fun {i x} hi hx => by
        obtain ⟨y, r, k⟩ := (D_iff hi x).1 hx
        rw [φ_spec r]; exact k
      label := fun {i y} hi hy => by
        obtain ⟨x, r⟩ := rl_surj t (sub hi _ hy)
        exact ⟨x, (D_iff hi x).2 ⟨y.1, r, hy⟩, Subtype.ext (φ_spec r)⟩
      lt_iff := fun hx hy => (rl_mono t (φ_rl hx) (φ_rl hy)).symm
      E_iff := fun {x y} hx hy => ⟨fun ⟨x', y', r, r', k⟩ => by rw [φ_spec r, φ_spec r']; exact k,
        fun k => ⟨_, _, φ_rl hx, φ_rl hy, k⟩⟩
      good := fun hi => (h _ hi).2.2 }
  exact ⟨C, sh.passes m, fun _ => rfl⟩

end Uni

open Uni
universe u

/-- **The eventual scheme holds at the natural numbers of every model of ZFC**,
for every delay. -/
theorem eventual_omega (M : Type u) [Uni M] (m : ℕ) : Eventual (Om M) m := by
  intro d x hx
  obtain ⟨W, hW⟩ := exists_om M
  obtain ⟨E, hE, low, good⟩ := exists_good (M := M) d
  have key : ∀ k ≤ d, ∀ (n : ℕ → Om M) (s : ℕ → St W), 0 < (s 0).n → Ch E d (d-k) s → (∀ i ≤ d-k, (s i).n = n i) →
      Eventually (Om M) m d k n := by
    intro k
    induction k with
    | zero =>
      intro _ n s p h e
      obtain ⟨C, c, k⟩ := exists_ilist hW hE low p h m
      exact ⟨C, c, fun i hi => (k i).trans (e i hi)⟩
    | succ k ih =>
      intro hk n s p h e
      obtain ⟨b, hb⟩ := (s (d-(k+1))).next good
      refine ⟨b, fun y hy => ?_⟩
      obtain ⟨s', hn, l, sub, g⟩ := hb y hy
      have j : d - k = d - (k+1) + 1 := by omega
      have old : ∀ i ≤ d-(k+1), Function.update s (d-k) s' i = s i := fun i hi => Function.update_of_ne (by omega) _ _
      have new : Function.update s (d-k) s' (d-(k+1)+1) = s' := by rw [← j]; exact Function.update_self _ _ _
      refine ih (by omega) _ (Function.update s (d-k) s') (by rw [old 0 (Nat.zero_le _)]; exact p) (fun i hi => ?_) fun i hi => ?_
      · rcases Nat.lt_succ_iff_lt_or_eq.1 (by omega : i < d-(k+1)+1) with hi | rfl
        · rw [old i hi.le, old (i+1) hi]; exact h i hi
        · rw [old _ le_rfl, new]; exact ⟨hn ▸ l, sub, g⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.1 (by omega : i < d-(k+1)+1+1) with hi | rfl
        · rw [old i (by omega), Function.update_of_ne (by omega)]; exact e i (by omega)
        · rw [new, ← j, Function.update_self]; exact hn
  obtain ⟨s, e⟩ := St.start hW x hx
  exact key d le_rfl _ (fun _ => s) (by rw [e]; exact hx) (fun i hi => by omega) fun _ _ => e

/-- **The selection scheme holds at the natural numbers of every model of ZFC.** -/
theorem selection_omega (M : Type u) [Uni M] (m : ℕ) : Selection (Om M) m := (eventual_omega M m).selection

/-- `σ` holds in every model of Peano arithmetic satisfying the selection scheme
with delay `s`. By completeness these are the consequences of the scheme. -/
def SelectionProves (s : ℕ) (σ : ArFml Empty 0) : Prop :=
  ∀ (N : Type u) [CommSemiring N] [LinearOrder N] [IsStrictOrderedRing N] [CanonicallyOrderedAdd N] [Peano N],
    Selection N s → σ.True N
/-- The same for the eventual scheme. -/
def EventualProves (s : ℕ) (σ : ArFml Empty 0) : Prop :=
  ∀ (N : Type u) [CommSemiring N] [LinearOrder N] [IsStrictOrderedRing N] [CanonicallyOrderedAdd N] [Peano N],
    Eventual N s → σ.True N

/-- Every consequence of the scheme is a theorem of ZFC, for every delay. -/
theorem SelectionProves.zfc {s : ℕ} {σ : ArFml Empty 0} (h : SelectionProves.{u} s σ) : ZFCProves.{u} σ := fun M mem ax =>
  letI : Uni M := ⟨mem, ax⟩
  (Om.omega_iff (M := M) σ).2 (h (Om M) (selection_omega M s))

/-- **The scheme and ZFC have the same arithmetic consequences**, as soon as
clause (b) sees one sample more. -/
theorem selection_iff_zfc {s : ℕ} (hs : 1 ≤ s) (σ : ArFml Empty 0) : SelectionProves.{u} s σ ↔ ZFCProves.{u} σ :=
  ⟨fun h => h.zfc, fun h _ _ _ _ _ _ k => zfc_arithmetic hs k h⟩

/-- The same for the eventual scheme. -/
theorem eventual_iff_zfc {s : ℕ} (hs : 1 ≤ s) (σ : ArFml Empty 0) : EventualProves.{u} s σ ↔ ZFCProves.{u} σ :=
  ⟨fun h M mem ax =>
    letI : Uni M := ⟨mem, ax⟩
    (Om.omega_iff (M := M) σ).2 (h (Om M) (eventual_omega M s)), fun h _ _ _ _ _ _ k => zfc_arithmetic_eventual hs k h⟩

end Samples

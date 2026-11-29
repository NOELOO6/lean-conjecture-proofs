module

public import Conjectures.MixedDigitSmallDivisors
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.Filter.AtTopBot.Archimedean

/-! # Passing from complete blocks to arbitrary initial intervals -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset Filter Topology
noncomputable section

def mean (f : ℕ → ℝ) (N : ℕ) := (∑ n∈range N,f n)/N

theorem mean_upper (f : ℕ → ℝ) {N w : ℕ} (hN : 0<N) (hw : 0<w) {c : ℝ} (hc : 0≤c)
    (hi : ∀ n<N, f n ≤ 1) (hb : ∀ j<N/w, total f w j ≤ w*c) :
    mean f N ≤ c+(w:ℝ)/N := by
  let q := N/w
  let u := N%w
  have e : q*w+u=N := Nat.div_add_mod' N w
  have hu : u<w := Nat.mod_lt _ hw
  have block : (∑ j∈range q,total f w j) ≤ (q:ℝ)*(w*c) := by
    simpa using sum_le_sum (s:=range q) (fun j hj => hb j (mem_range.mp hj))
  have rem : (∑ n∈range u,f (q*w+n)) ≤ (u:ℝ) := by
    simpa using sum_le_sum (s:=range u) (fun n hn => hi (q*w+n) (by have := mem_range.mp hn; omega))
  have er : (q:ℝ)*w+u=N := by exact_mod_cast e
  have u' : (u:ℝ)≤w := by exact_mod_cast hu.le
  rw [mean,div_le_iff₀ (by exact_mod_cast hN : (0:ℝ)<N)]
  rw [add_mul,div_mul_cancel₀ _ (by exact_mod_cast hN.ne' : (N:ℝ)≠0)]
  conv_lhs => arg 1;rw [← e]
  rw [sum_range_add,blocks_sum]
  change (∑ j∈range q,total f w j)+(∑ n∈range u,f (q*w+n)) ≤ _
  nlinarith [mul_nonneg (Nat.cast_nonneg u : (0:ℝ)≤u) hc]

theorem mean_error (f : ℕ → ℝ) {N w : ℕ} (hN : 0<N) (hw : 0<w)
    {c δ : ℝ} (hc : 0≤c) (hc1 : c≤1) (hδ : 0≤δ)
    (hi : ∀ n, 0≤f n ∧ f n≤1) (hb : ∀ j, |total f w j-w*c| ≤ w*δ) :
    |mean f N-c| ≤ δ+(w:ℝ)/N := by
  have upper := mean_upper f hN hw (c:=c+δ) (by linarith) (fun n _ => (hi n).2) (by
    intro j _
    have h := (abs_le.mp (hb j)).2
    linarith)
  let g := fun n => 1-f n
  have lower := mean_upper g hN hw (c:=1-c+δ) (by linarith) (fun n _ => by
    dsimp [g]; linarith [(hi n).1]) (by
    intro j _
    have h := (abs_le.mp (hb j)).1
    have e : total g w j=w-total f w j := by simp [total,g,sum_sub_distrib]
    rw [e]; linarith)
  have eg : mean g N=1-mean f N := by
    simp [mean,g,sum_sub_distrib,sub_div,(show (N:ℝ)≠0 by exact_mod_cast hN.ne')]
  rw [eg] at lower
  rw [abs_le]; constructor <;> linarith

theorem weight_pos (R : Radix) (k : ℕ) : 0<weight R k := width_pos R 0 k

theorem weight_strict (R : Radix) : StrictMono (weight R) := by
  apply strictMono_nat_of_lt_succ
  intro k
  rw [weight_next]
  exact lt_mul_of_one_lt_right (weight_pos R k) (by have := R.lower k;omega)

theorem weight_dvd (R : Radix) {i j : ℕ} (h : i≤j) : weight R i∣weight R j := by
  induction j,h using Nat.le_induction with
  | base => exact dvd_rfl
  | succ n _ ih => rw [weight_next]; exact ih.trans (dvd_mul_right _ _)

theorem level_exists (R : Radix) (N : ℕ) : ∃ j, N<weight R (j+4) := by
  exact ⟨N,lt_of_lt_of_le (by omega : N<N+4) ((weight_strict R).id_le _)⟩

def level (R : Radix) (N : ℕ) := Nat.find (level_exists R N)

theorem band_upper (R : Radix) (N : ℕ) : N<weight R (level R N+4) := Nat.find_spec (level_exists R N)

theorem band_lower (R : Radix) {N : ℕ} (hN : weight R 3≤N) : weight R (level R N+3)≤N := by
  cases e : level R N with
  | zero => simpa using hN
  | succ k =>
    have h : ¬N<weight R (k+4) := Nat.find_min (level_exists R N) (by change k<level R N;omega)
    exact Nat.le_of_not_gt h

theorem level_limit (R : Radix) : Tendsto (level R) atTop atTop := by
  apply tendsto_atTop.2
  intro K
  filter_upwards [eventually_ge_atTop (weight R (K+4))] with N hN
  have e := band_upper R N
  have := (weight_strict R).lt_iff_lt.mp (hN.trans_lt e)
  omega

theorem radix_limit (R : Radix) : Tendsto (fun N => R.r (level R N)) atTop atTop :=
  tendsto_atTop_mono (fun N => by have := R.lower (level R N);omega) (level_limit R)

end
end Conjectures.MixedDigit

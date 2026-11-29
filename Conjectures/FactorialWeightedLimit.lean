module

public import Conjectures.FactorialDivisorSums

/-! # The precise limiting series for A356459 -/

@[expose] public section
namespace Conjectures.FactorialAverages
open Finset Filter Topology

theorem sum_one_through {R : Type*} [AddCommMonoid R] (f : ℕ → R) (n : ℕ) :
    ∑ k∈Icc 1 n,f k=∑ j∈range n,f (j+1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_Icc_succ_top (by omega),sum_range_succ,ih]

theorem weighted_tsum (n : ℕ) : (weightedSum n:ℝ)/((n.factorial:ℝ)*(n:ℝ)^2)=∑' i,weightedTerm n i := by
  rw [tsum_eq_sum (s:=range n) (fun i hi => by
    have h : n < i+1 := by simp only [mem_range,not_lt] at hi;omega
    simp [weightedTerm,flRatio,Nat.div_eq_of_lt h])]
  rw [weighted_expand,sum_one_through]
  simp_rw [← sum_div,triangular_Icc]
  rw [mul_div_assoc,← mul_div_assoc,div_mul_eq_div_div]
  rw [mul_div_cancel_left₀ _ (by positivity : (n.factorial:ℝ)≠0),sum_div]
  apply sum_congr rfl
  intro i _
  unfold weightedTerm flRatio
  rcases eq_or_ne n 0 with rfl|nz
  · simp
  · have pos : (n:ℝ)≠0 := by exact_mod_cast nz
    field_simp <;> ring

theorem term_bound (n i : ℕ) (hn : 0 < n) : ‖weightedTerm n i‖ ≤ ((i+1).factorial:ℝ)⁻¹ := by
  have pos : 0 ≤ flRatio n (i+1) := by unfold flRatio;positivity
  have nr : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have top : flRatio n (i+1) ≤ 1 := (flRatio_le (by omega)).trans (by
    rw [div_le_one (by positivity)];exact_mod_cast Nat.succ_pos i)
  have inv : (n:ℝ)⁻¹ ≤ 1 := (inv_le_one₀ (by positivity)).mpr nr
  have num : flRatio n (i+1)*(flRatio n (i+1)+(n:ℝ)⁻¹) ≤ 1*(1+1) :=
    mul_le_mul top (add_le_add top inv) (by positivity) zero_le_one
  unfold weightedTerm
  rw [Real.norm_eq_abs,abs_of_nonneg (by positivity),div_le_iff₀ (by positivity)]
  have fac : ((i+1).factorial:ℝ)≠0 := by positivity
  rw [show ((i+1).factorial:ℝ)⁻¹*(2*((i+1).factorial:ℝ))=2 by field_simp]
  linarith

theorem weighted_asymptotic :
    Tendsto (fun n : ℕ => (weightedSum n:ℝ)/((n.factorial:ℝ)*(n:ℝ)^2))
      atTop (𝓝 (∑' i,weightedLimit i)) := by
  simp_rw [weighted_tsum]
  apply tendsto_tsum_of_dominated_convergence inv_factorial_sum weighted_term_limit
  filter_upwards [eventually_ge_atTop 1] with n hn
  exact fun i => term_bound n i hn

theorem weighted_nonneg (i : ℕ) : 0 ≤ weightedLimit i := by unfold weightedLimit;positivity

theorem weight_le_fact (i : ℕ) : weightedLimit i ≤ ((i+1).factorial:ℝ)⁻¹ := by
  unfold weightedLimit
  rw [one_div]
  apply inv_anti₀ (by positivity)
  have a : (1:ℝ) ≤ 2*(i+1:ℝ)^2 := by nlinarith [sq_nonneg (i:ℝ),Nat.cast_nonneg (α:=ℝ) i]
  simpa using mul_le_mul_of_nonneg_right a (by positivity : 0 ≤ ((i+1).factorial:ℝ))

theorem weighted_summable : Summable weightedLimit :=
  Summable.of_nonneg_of_le weighted_nonneg weight_le_fact inv_factorial_sum

theorem tail_geometric (f : ℕ → ℝ) (hpos : ∀ i,0 ≤ f i)
    (hle : ∀ i,f i ≤ ((i+1).factorial:ℝ)⁻¹) (r : ℕ) :
    ∑' j,f (j+r) ≤ 2*((r+1).factorial:ℝ)⁻¹ := by
  have geom : Summable (fun j : ℕ => ((r+1).factorial:ℝ)⁻¹*(1/2:ℝ)^j) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have dom (j : ℕ) : f (j+r) ≤ ((r+1).factorial:ℝ)⁻¹*(1/2:ℝ)^j := by
    apply (hle _).trans
    rw [show j+r+1=r+1+j by omega]
    exact tail_factorial (by omega)
  have sf:=Summable.of_nonneg_of_le (fun j => hpos (j+r)) dom geom
  apply (sf.tsum_le_tsum dom geom).trans_eq
  rw [tsum_mul_left,tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
  ring

end Conjectures.FactorialAverages

module

public import Conjectures.HarmonicQuotientBins

/-! # The limiting harmonic contribution from a fixed quotient -/

@[expose] public section
namespace Conjectures.FactorialAverages
open Filter Topology Finset

theorem block_limit (j : ℕ) (hj : 0 < j) :
    Tendsto (fun n => block n j) atTop (𝓝 (Real.log (1+(j:ℝ)⁻¹))) := by
  have centered (k : ℕ) (hk : 0 < k) : Tendsto
      (fun n : ℕ => H (n/k)-Real.log ((n/k:ℕ):ℝ)) atTop (𝓝 Real.eulerMascheroniConstant) := by
    simp_rw [H_eq]
    exact Real.tendsto_harmonic_sub_log.comp (div_atTop k hk)
  have a:=flRatio_limit j hj
  have b:=flRatio_limit (j+1) (by omega)
  have kr : (0:ℝ)<j := by exact_mod_cast hj
  have ratio:=a.div b (by positivity)
  have logs:=ratio.log (by positivity)
  have cst : (1/(j:ℝ))/(1/((j+1:ℕ):ℝ))=1+(j:ℝ)⁻¹ := by push_cast;field_simp
  rw [cst] at logs
  have lim:=((centered j hj).sub (centered (j+1) (by omega))).add logs
  simp only [sub_self,zero_add] at lim
  apply lim.congr'
  · filter_upwards [eventually_ge_atTop (j+1)] with n hn
    have nj : 0 < n/j := Nat.div_pos (by omega) hj
    have nk : 0 < n/(j+1) := Nat.div_pos hn (by omega)
    have pn : (0:ℝ)<n := by exact_mod_cast (by omega : 0<n)
    have pj : (0:ℝ)<((n/j:ℕ):ℝ) := by exact_mod_cast nj
    have pk : (0:ℝ)<((n/(j+1):ℕ):ℝ) := by exact_mod_cast nk
    change (_-_ - (_-_) + Real.log (flRatio n j/flRatio n (j+1)))=_
    have cancel : flRatio n j/flRatio n (j+1)=((n/j:ℕ):ℝ)/((n/(j+1):ℕ):ℝ) := by
      unfold flRatio
      field_simp
    rw [cancel,Real.log_div pj.ne' pk.ne']
    unfold block
    ring

theorem harmonic_asymptotic :
    Tendsto (fun n : ℕ => (harmonicSum n:ℝ)/(n.factorial:ℝ))
      atTop (𝓝 (∑' i,harmonicLimit i)) := by
  simp_rw [harmonic_tsum]
  apply tendsto_tsum_of_dominated_convergence (inv_factorial_sum.mul_left 2)
  · intro i
    simpa only [harmonicTerm,harmonicLimit,Nat.cast_add,Nat.cast_one] using
      (block_limit (i+1) (by omega)).div_const ((i+1).factorial:ℝ)
  · apply Eventually.of_forall
    intro n i
    obtain ⟨pos,le⟩:=block_bounds n (i+1) (by omega)
    unfold harmonicTerm
    rw [Real.norm_eq_abs,abs_of_nonneg (by positivity),div_eq_mul_inv]
    exact mul_le_mul_of_nonneg_right le (by positivity)

theorem harmonic_nonneg (i : ℕ) : 0 ≤ harmonicLimit i := by
  unfold harmonicLimit
  apply div_nonneg _ (by positivity)
  apply Real.log_nonneg
  have : (0:ℝ) ≤ (i+1:ℝ)⁻¹ := by positivity
  linarith

theorem harmonic_le_fact (i : ℕ) : harmonicLimit i ≤ ((i+1).factorial:ℝ)⁻¹ := by
  have h : 0 < 1+(i+1:ℝ)⁻¹ := by positivity
  have inv : (i+1:ℝ)⁻¹ ≤ 1 := (inv_le_one₀ (by positivity)).mpr (by have := Nat.cast_nonneg (α:=ℝ) i;linarith)
  have logle:=Real.log_le_sub_one_of_pos h
  unfold harmonicLimit
  rw [div_eq_mul_inv]
  simpa only [one_mul] using mul_le_mul_of_nonneg_right (by linarith : Real.log (1+(i+1:ℝ)⁻¹) ≤ 1)
    (by positivity : 0 ≤ ((i+1).factorial:ℝ)⁻¹)

end Conjectures.FactorialAverages

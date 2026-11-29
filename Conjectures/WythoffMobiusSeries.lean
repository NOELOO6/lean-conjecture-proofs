module

public import Mathlib.NumberTheory.LSeries.Dirichlet
public import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
public import Mathlib.Tactic

/-! The reciprocal-zeta factor in the visible-point density. -/

@[expose] public section
namespace Conjectures.Wythoff
open ArithmeticFunction Finset
open scoped ArithmeticFunction.Moebius ArithmeticFunction.zeta
noncomputable section

theorem coprime_indicator (g : ℕ) :
    (∑ d∈g.divisors,(moebius d:ℝ)) = if g=1 then 1 else 0 := by
  have e := DFunLike.congr_fun (coe_moebius_mul_coe_zeta (R:=ℝ)) g
  simpa only [coe_mul_zeta_apply,intCoe_apply,one_apply] using e

theorem mobius_series_value :
    (∑' d : ℕ,(moebius d:ℝ)/(d:ℝ)^2)=6/Real.pi^2 := by
  have hs : 1<(2:ℂ).re := by norm_num
  have h := LSeries_zeta_mul_Lseries_moebius hs
  rw [LSeries_zeta_eq_riemannZeta hs,riemannZeta_two] at h
  have e : LSeries (fun n : ℕ => (moebius n:ℂ)) 2=
      (↑(∑' d : ℕ,(moebius d:ℝ)/(d:ℝ)^2):ℂ) := by
    rw [Complex.ofReal_tsum]
    apply tsum_congr
    intro n
    by_cases hn : n=0
    · simp [hn,LSeries.term]
    · simp [LSeries.term,hn,Complex.cpow_ofNat]
  change ((Real.pi:ℂ)^2/6)*LSeries (fun n : ℕ => (moebius n:ℂ)) 2=1 at h
  rw [e] at h
  have hR : (Real.pi^2/6)*(∑' d : ℕ,(moebius d:ℝ)/(d:ℝ)^2)=1 := by exact_mod_cast h
  apply (eq_div_iff (by positivity : (Real.pi^2:ℝ)≠0)).mpr
  linarith

end
end Conjectures.Wythoff

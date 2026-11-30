import Conjectures.DoubleSchurHolomorphic
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution

/-! The finite convolution formula is the genuine exponential of the connected bivariate series. -/
namespace Conjectures.DoubleSchur
open Finset PowerSeries
noncomputable section
variable {K : Type*} [Field K] [CharZero K]

def realize (F : Series K) (x y : List (Laurent K)) : PowerSeries (PowerSeries (Laurent K)) :=
  mk fun d => mk fun e => F d e x y

def scalarHom : K →+* PowerSeries (Laurent K) :=
  PowerSeries.C.comp ((HahnSeries.ofPowerSeries ℤ K).comp PowerSeries.C)

def exponentialKernel : PowerSeries (PowerSeries (Laurent K)) :=
  (PowerSeries.exp K).map scalarHom

omit [CharZero K] in
lemma realize_mul (A B : Series K) (x y : List (Laurent K)) :
    realize (mulSlice A B) x y = realize A x y * realize B x y := by
  apply PowerSeries.ext
  intro d
  apply PowerSeries.ext
  intro e
  simp only [realize,mulSlice,coeff_mk,coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,map_sum]

omit [CharZero K] in
lemma realize_power (A : Series K) (x y : List (Laurent K)) (r : ℕ) :
    realize (convolutionPower A r) x y = (realize A x y)^r := by
  induction r with
  | zero =>
    apply PowerSeries.ext
    intro d
    apply PowerSeries.ext
    intro e
    by_cases hd : d=0 <;> by_cases he : e=0 <;> simp [realize,convolutionPower,coeff_one,hd,he]
  | succ r ih => rw [convolutionPower,realize_mul,ih,pow_succ']

lemma kernel_coeff (r : ℕ) :
    coeff r (exponentialKernel (K:=K)) = C (embed (C ((r.factorial : K)⁻¹))) := by
  rw [exponentialKernel,PowerSeries.coeff_map,PowerSeries.coeff_exp]
  have h : algebraMap ℚ K (1 / (r.factorial:ℚ)) = (r.factorial:K)⁻¹ := by simp
  rw [h]
  rfl

theorem actual_exponential (A : Series K) (x y : List (Laurent K))
    (hp : ∀ e, A 0 e x y = 0) :
    realize (expSlices A) x y = (exponentialKernel (K:=K)).subst (realize A x y) := by
  have h0 : constantCoeff (realize A x y) = 0 := by
    apply PowerSeries.ext
    intro e
    rw [← coeff_zero_eq_constantCoeff_apply]
    simp [realize,hp]
  apply PowerSeries.ext
  intro d
  rw [coeff_subst' (HasSubst.of_constantCoeff_zero' h0)]
  have hs : Function.support (fun r : ℕ => coeff r (exponentialKernel (K:=K)) •
      coeff d ((realize A x y)^r)) ⊆ (range (d+1) : Set ℕ) := by
    intro r hr
    by_contra h
    have hlt : d < r := by change r ∉ range (d+1) at h; simp only [mem_range] at h; omega
    have hd := pow_dvd_pow_of_dvd (X_dvd_iff.mpr h0) r
    apply hr
    change coeff r (exponentialKernel (K:=K)) • coeff d ((realize A x y)^r) = 0
    rw [(X_pow_dvd_iff.mp hd) d hlt,smul_zero]
  rw [finsum_eq_sum_of_support_subset _ hs]
  apply PowerSeries.ext
  intro e
  simp only [map_sum,kernel_coeff,smul_eq_mul,coeff_C_mul]
  simp_rw [← realize_power]
  simp [realize,expSlices]

end
end Conjectures.DoubleSchur

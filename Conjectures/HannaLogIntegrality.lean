module

public import Conjectures.HannaLogTransform
public import Mathlib.RingTheory.PowerSeries.Inverse

/-! # Integrality via finite sums of exponential functions

At each degree, only a finite truncation of the integral inverse series
contributes. Each integral multiple of exp(jx)(exp(x)−1)^k has an
integral transform by induction on k. Formal substitution preserves
agreement through the truncation degree.
-/

@[expose] public section
namespace Conjectures.HannaLog
open PowerSeries Finset Reversion
open scoped PowerSeries
noncomputable section

def liftZ : ZS →+* S := map (Int.castRingHom ℚ)
def unitStep : S := exp ℚ-1

theorem unitStep_vanish : Vanish unitStep := by simp [unitStep,Vanish]

theorem transform_ne (f : S) : transform f≠0 := by
  intro h
  have e:=transform_initial f
  rw [h,map_zero] at e
  exact zero_ne_one e

theorem lift_inv {z : ZS} {f g : S} (hz : liftZ z=f)
    (hc : constantCoeff f=1) (hfg : f*g=1) : ∃ w : ZS,liftZ w=g := by
  have c : ((constantCoeff z : ℤ):ℚ)=1 := by
    rw [←hz,←coeff_zero_eq_constantCoeff_apply,liftZ,coeff_map,coeff_zero_eq_constantCoeff_apply] at hc
    exact hc
  have cz : constantCoeff z=1 := by exact_mod_cast c
  refine ⟨invOfUnit z 1,?_⟩
  have ne : f≠0 := by intro h;rw [h,map_zero] at hc;exact zero_ne_one hc
  apply mul_left_cancel₀ ne
  calc f*liftZ (invOfUnit z 1) = liftZ (z*invOfUnit z 1) := by rw [map_mul,hz]
       _ = 1 := by rw [mul_invOfUnit z 1 cz,map_one]
       _ = f*g := hfg.symm

def integralInputs : AddSubgroup S where
  carrier := {f | ∃ z : ZS,liftZ z=transform f}
  zero_mem' := ⟨1,by rw [map_one,transform_zero]⟩
  add_mem' := by
    rintro f g ⟨z,hz⟩ ⟨w,hw⟩
    exact ⟨z*w,by rw [map_mul,hz,hw,transform_add]⟩
  neg_mem' := by
    rintro f ⟨z,hz⟩
    exact lift_inv hz (transform_initial f) (transform_neg f)

theorem phase_integral (j : ℤ) : phase (j:ℚ)∈integralInputs := by
  apply lift_inv (z:=1-C j*X) (f:=linear (j:ℚ))
  · simp [liftZ,linear]
  · simp [linear]
  · rw [mul_comm,transform_phase]

theorem translated_powers (k : ℕ) (j : ℤ) :
    phase (j:ℚ)*unitStep^k∈integralInputs := by
  induction k generalizing j with
  | zero => simpa using phase_integral j
  | succ k ih =>
    have e : phase (j:ℚ)*exp ℚ=phase ((j+1:ℤ):ℚ) := by
      have h:=phase_add (j:ℚ) 1
      simpa [phase] using h
    have h : phase (j:ℚ)*unitStep^(k+1)=
        phase ((j+1:ℤ):ℚ)*unitStep^k-phase (j:ℚ)*unitStep^k := by
      rw [←e,pow_succ,show unitStep=exp ℚ-1 from rfl]
      ring
    rw [h]
    exact integralInputs.sub_mem (ih (j+1)) (ih j)

theorem weighted_powers (z : ℤ) (k : ℕ) :
    C (z:ℚ)*unitStep^k∈integralInputs := by
  have p := translated_powers k 0
  have p' : unitStep^k∈integralInputs := by simpa [phase_zero] using p
  have e:=integralInputs.zsmul_mem p' z
  simpa only [zsmul_eq_mul,map_intCast] using e

def approx (h : ZS) (N : ℕ) : S := ∑ k∈range N,C ((coeff k h:ℤ):ℚ)*unitStep^k

theorem approx_integral (h : ZS) (N : ℕ) : approx h N∈integralInputs :=
  integralInputs.sum_mem fun k _ => weighted_powers _ k

theorem approx_close (h : ZS) (N : ℕ) :
    Close N ((liftZ h).subst unitStep) (approx h N) := by
  apply (close_iff ..).mpr
  intro n hn
  rw [coeff_comp _ _ unitStep_vanish,approx,map_sum]
  simp only [liftZ,coeff_map,Int.coe_castRingHom,coeff_C_mul]
  apply Finset.sum_subset (Finset.range_mono (by omega : n+1 ≤ N))
  intro k hk hkn
  have hnk : n < k := by simp only [mem_range] at hkn;omega
  obtain ⟨u,hu⟩:=X_dvd_iff.mpr unitStep_vanish
  rw [hu,mul_pow,coeff_X_pow_mul',if_neg (by omega),mul_zero]

theorem transform_close {N : ℕ} {f g : S} (h : Close N f g) :
    Close N (transform f) (transform g) := by
  apply close_comp (weight_zero_constant f) (weight_zero_constant g) _ (close_refl ..)
  apply (close_iff ..).mpr
  intro n hn
  simp only [weight,coeff_mk,(close_iff ..).mp h n hn]

theorem integral_substitution (h : ZS) : (liftZ h).subst unitStep∈integralInputs := by
  classical
  have each (n : ℕ) : ∃ z : ℤ,(z:ℚ)=coeff n (transform ((liftZ h).subst unitStep)) := by
    obtain ⟨z,hz⟩:=approx_integral h (n+1)
    refine ⟨coeff n z,?_⟩
    have e:= (close_iff ..).mp (transform_close (approx_close h (n+1))) n (by omega)
    rw [←hz] at e
    simpa [liftZ,coeff_map] using e.symm
  refine ⟨mk (fun n => (each n).choose),?_⟩
  ext n
  simpa [liftZ,coeff_map] using (each n).choose_spec

end
end Conjectures.HannaLog

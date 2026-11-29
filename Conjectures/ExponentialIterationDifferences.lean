module

public import Conjectures.ExponentialIterationJets

/-! # The first two coefficients of each forward difference -/
@[expose] public section
namespace Conjectures.ExpIteration
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

def leading (k : ℕ) : ℚ := k.factorial/(2:ℚ)^k
def second (k : ℕ) : ℚ := leading (k+1)*((k:ℚ)/2-(harmonic (k+1)-1)/3)
def difference (k : ℕ) : ℚ⟦X⟧ := (delta^k) X

theorem lead_next (k : ℕ) : leading (k+1)=(k+1)/2*leading k := by
  simp only [leading,Nat.factorial_succ,Nat.cast_mul,Nat.cast_add,Nat.cast_one,pow_succ]
  ring

theorem second_next (k : ℕ) : second (k+1)=
    ((k+1)/6+(k+1)*k/8)*leading k+(k+2)/2*second k := by
  have nz : (k:ℚ)+2≠0 := by positivity
  rw [second,second,lead_next (k+1),harmonic_succ (k+1),lead_next k]
  push_cast
  rw [show (k:ℚ)+1+1=k+2 by ring]
  field_simp
  ring

theorem diff_factor (k : ℕ) : ∃ v : ℚ⟦X⟧, difference k=X^(k+1)*v ∧
    constantCoeff v=leading k ∧ coeff 1 v=second k := by
  induction k with
  | zero =>
    refine ⟨1,by simp [difference],by simp [leading],?_⟩
    simp [second,harmonic_succ,harmonic_zero]
  | succ k ih =>
    obtain ⟨v,h,h₀,h₁⟩ := ih
    obtain ⟨w,hw,lw,sw⟩ := delta_step (k+1) v
    refine ⟨w,?_,?_,?_⟩
    · rw [difference,pow_succ',Module.End.mul_apply,←difference,h,hw]
    · rw [lw,h₀,lead_next];push_cast;ring
    · rw [sw,h₀,h₁,second_next];push_cast;ring

theorem diff_low (k j : ℕ) (hj : j≤k) : coeff j (difference k)=0 := by
  obtain ⟨v,e,_,_⟩ := diff_factor k
  simp [e,coeff_X_pow_mul',show ¬k+1≤j by omega]

theorem diff_leading (k : ℕ) : coeff (k+1) (difference k)=leading k := by
  obtain ⟨v,e,h,_⟩ := diff_factor k
  simpa [e,coeff_X_pow_mul',coeff_zero_eq_constantCoeff_apply] using h

theorem diff_second (k : ℕ) : coeff (k+2) (difference k)=second k := by
  obtain ⟨v,e,_,h⟩ := diff_factor k
  rw [e,coeff_X_pow_mul',if_pos (by omega),show k+2-(k+1)=1 by omega,h]

end
end Conjectures.ExpIteration

import Conjectures.SchroderFamilies

namespace Conjectures.SchroderPeaks
open Finset PowerSeries
noncomputable section
abbrev R := Polynomial ℤ
abbrev Series := PowerSeries R

def levelCoeff (f : ℕ → ℤ) (h : ℕ) : R := Polynomial.C (f h)
def archCoeff (g : ℕ → ℤ) (h : ℕ) : R := Polynomial.C (g h)*Polynomial.X
def series (f g : ℕ → ℤ) (h : ℕ) : Series := mk (row f g h)

lemma series_constant (f g : ℕ → ℤ) (h : ℕ) : constantCoeff (series f g h)=1 := row_zero .. 

def denom (f g : ℕ → ℤ) (h : ℕ) (tail : Series) : Series :=
  1-X*(C (levelCoeff f h)+C (archCoeff g h)*tail)

/-- The finite continued fraction with d levels and a unit terminal tail. -/
def fraction (f g : ℕ → ℤ) : ℕ → ℕ → Series
  | 0,_ => 1
  | d+1,h => invOfUnit (denom f g h (fraction f g d (h+1))) 1

theorem fraction_mul (f g : ℕ → ℤ) (d h : ℕ) :
    denom f g h (fraction f g d (h+1))*fraction f g (d+1) h=1 :=
  mul_invOfUnit _ _ (by simp [denom])

theorem series_mul (f g : ℕ → ℤ) (h : ℕ) :
    denom f g h (series f g (h+1))*series f g h=1 := by
  have he : series f g h = 1 +
      (C (levelCoeff f h)*series f g h+
        C (archCoeff g h)*(series f g (h+1)*series f g h))*X := by
    apply PowerSeries.ext
    intro n
    cases n with
    | zero => simp [coeff_zero_eq_constantCoeff_apply,series_constant]
    | succ n =>
      rw [map_add,coeff_succ_mul_X,coeff_one,if_neg (Nat.succ_ne_zero _),zero_add,
        map_add,coeff_C_mul,coeff_C_mul,coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
      simpa only [series,coeff_mk,levelCoeff,archCoeff] using row_next f g h n
  unfold denom
  linear_combination he

theorem stabilization (f g : ℕ → ℤ) (d h : ℕ) :
    (X:Series)^(d+1) ∣ series f g h-fraction f g d h := by
  induction d generalizing h with
  | zero => simp [fraction,X_dvd_iff,series_constant]
  | succ d ih =>
    obtain ⟨u,hu⟩ := ih (h+1)
    have hf := fraction_mul f g d h
    have hs := series_mul f g h
    unfold denom at hf hs
    refine ⟨C (archCoeff g h)*u*(series f g h*fraction f g (d+1) h),?_⟩
    have e : series f g h-fraction f g (d+1) h =
        X*C (archCoeff g h)*(series f g (h+1)-fraction f g d (h+1))*
          (series f g h*fraction f g (d+1) h) := by
      linear_combination fraction f g (d+1) h * hs - series f g h * hf
    rw [e,hu,pow_succ (X:Series) (d+1)]
    ring

def pathCount (f g : ℕ → ℤ) (n k : ℕ) : ℤ :=
  ∑ p ∈ (family n).filter (fun p => p.rises=k), peakWeight f g p

lemma coefficient_row (f g : ℕ → ℤ) (n k : ℕ) :
    (row f g 0 n).coeff k=pathCount f g n k := by
  rw [row,Polynomial.finset_sum_coeff,pathCount,sum_filter]
  apply sum_congr rfl
  intro p _
  simp [contribution,Polynomial.coeff_C_mul,Polynomial.coeff_X_pow,peak_weight_eq,eq_comm]

/-- The integer-weighted peak enumerator is the coefficient of every sufficiently long truncation. -/
theorem solution (f g : ℕ → ℤ) (n k d : ℕ) (hd : n≤d) :
    (coeff n (fraction f g d 0)).coeff k = pathCount f g n k := by
  have h := (X_pow_dvd_iff.mp (stabilization f g d 0)) n (by omega)
  rw [map_sub,sub_eq_zero] at h
  rw [←h]
  simpa only [series,coeff_mk] using coefficient_row f g n k

#print axioms solution
end
end Conjectures.SchroderPeaks

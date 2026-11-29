/-
Mathar’s recurrence for Manyama’s binomial series

Does Mathar’s five-term recurrence follow from the binomial series and its normalized
square root?

In 2025, R. J. Mathar conjectured a five-term recurrence for the coefficients of
B/√(1+4(B−1)/5), where the coefficient of xⁿ in B is binomial(5n,n). The proof constructs
the normalized square root, identifies the binomial input coefficient by coefficient, and
derives the recurrence for every n ≥ 4.

The parameter z = 1/√(5−4g), with g = 1+xg⁵, makes both the generating function and its
derivatives rational. Applying 8x d/dx in this parameter reduces Mathar’s identity to
polynomial arithmetic. Lean checks the integer coefficients of every derivative and
cancellation.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A387084.md
-/

import Conjectures.A387084Binomials
import Conjectures.A387084RecurrenceCertificate

/-! # Mathar’s conjectured recurrence for Manyama’s sequence A387084

The original generating function is B/√(1+4(B−1)/5), with
B = ∑ binomial(5n,n) Xⁿ. The square root has constant term one.
-/

namespace A387084
open PowerSeries RecurrenceCertificate
open scoped PowerSeries
noncomputable section

/-- The explicit series in the rational parameter. -/
def F : ℚ⟦X⟧ := g*z

/-- The squaring identity for the normalized quotient, with the factor five cleared. -/
def Normalized (S : ℚ⟦X⟧) : Prop :=
  constantCoeff S = 1 ∧ S^2*(1+4*B)=5*B^2

theorem normalized : Normalized F := by
  constructor
  · simp [F,g_zero,z_zero]
  · rw [← binomial_series]
    change (g*z)^2*(1+4*(g*z^2))=5*(g*z^2)^2
    linear_combination (g*z)^2*four_g

/-- The original normalized radical and the literal quotient by that radical. -/
theorem original_quotient :
    constantCoeff z = 1 ∧ z^2=1+C (4/5:ℚ)*(B-1) ∧ F=B*z⁻¹ := by
  refine ⟨z_zero,?_,?_⟩
  · have hc : (5:ℚ⟦X⟧)*C (4/5:ℚ)=4 := by
      rw [← map_ofNat (C (R := ℚ)) 5,← map_mul]
      norm_num [map_ofNat]
    have h5 : (5:ℚ⟦X⟧) ≠ 0 := by
      intro he
      have := congrArg (constantCoeff (R := ℚ)) he
      norm_num [map_ofNat] at this
    apply mul_left_cancel₀ h5
    rw [← binomial_series]
    linear_combination -four_g - (g*z^2-1)*hc
  · rw [← binomial_series]
    change g*z = g*z^2*z⁻¹
    linear_combination -(g*z)*(PowerSeries.mul_inv_cancel z (by simp [z_zero]))

theorem normalized_unique {S : ℚ⟦X⟧} (hs : Normalized S) : S=F := by
  have nonzero : 1+4*B≠0 := by
    intro hz
    have := congrArg (constantCoeff (R := ℚ)) hz
    rw [← binomial_series] at this
    norm_num [map_ofNat,g_zero,z_zero] at this
  have he : S^2=F^2 := mul_right_cancel₀ nonzero (hs.2.trans normalized.2.symm)
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp he with h | h
  · exact h
  · have hz := hs.1
    rw [h,map_neg,normalized.1] at hz
    norm_num at hz

/-- The five polynomial coefficients in R. J. Mathar's recurrence. -/
def p0 (n : ℚ) := 3902464*n*(8*n-5)*(8*n-3)*(8*n-1)*(8*n+1)
def p1 (n : ℚ) := 80*(-12565760000*n^5+68448000000*n^4-163457516000*n^3
  +200475354000*n^2-122843089511*n+29804717943)
def p2 (n : ℚ) := 125000*(134055000*n^5-1109795000*n^4+3726971625*n^3
  -6307124125*n^2+5325821766*n-1769460798)
def p3 (n : ℚ) := 48828125*(-1556875*n^5+15845625*n^4-60659875*n^3
  +103818375*n^2-67764178*n+1391424)
def p4 (n : ℚ) := -152587890625*(5*n-16)*(n-3)*(5*n-19)*(5*n-18)*(5*n-17)

def recurrenceAt (S : ℚ⟦X⟧) (n : ℕ) : Prop :=
  p0 n*coeff n S + p1 n*coeff (n-1) S + p2 n*coeff (n-2) S +
    p3 n*coeff (n-3) S + p4 n*coeff (n-4) S=0

private theorem differential :
    combine (iter F) 0 c0 + X*combine (iter F) 0 c1 + X^2*combine (iter F) 0 c2 +
      X^3*combine (iter F) 0 c3 + X^4*combine (iter F) 0 c4 = 0 := by
  have hW : D (4*z) = (4*z)*ev (((1:ℕ):Poly)*Q) := by
    have h4 : D 4=0 := D.map_natCast 4
    simp only [Derivation.leibniz,smul_eq_mul,h4,mul_zero,add_zero,Nat.cast_one,one_mul,
      ev,Q,map_add,map_sub,map_mul,map_pow,map_ofNat,map_one,Polynomial.aeval_X]
    rw [velocity]
    ring
  have hs : (4*z)*F=ev seed := by
    simp only [F,ev,seed,map_sub,map_mul,map_pow,map_ofNat,map_one,Polynomial.aeval_X]
    linear_combination four_g
  have h := congrArg ev certificate
  simp only [map_add,map_zero] at h
  rw [← clear_shift (4*z) F 1 0 4 c0 hW hs,← clear_shift (4*z) F 1 1 3 c1 hW hs,
    ← clear_shift (4*z) F 1 2 2 c2 hW hs,← clear_shift (4*z) F 1 3 1 c3 hW hs,
    ← clear_shift (4*z) F 1 4 0 c4 hW hs] at h
  have four_ne : (4:ℚ⟦X⟧) ≠ 0 := by
    intro hf
    have := congrArg (constantCoeff (R := ℚ)) hf
    norm_num [map_ofNat] at this
  apply mul_left_cancel₀ (a := (ev denominator)^4*(4*z))
    (mul_ne_zero (pow_ne_zero _ denom_ne) (mul_ne_zero four_ne z_ne))
  rw [mul_zero]
  simpa only [Nat.reduceAdd,pow_zero,pow_one,one_mul,mul_add,mul_assoc] using h

/-- Mathar’s recurrence for every index at which all five terms are defined. -/
theorem recurrence (m : ℕ) (hm : 4 ≤ m) : recurrenceAt F m := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le hm
  rw [Nat.add_comm 4 n]
  change p0 _ * _ + _ + _ + _ + _ = _
  rw [show n+4-1=n+3 by omega,show n+4-2=n+2 by omega,
    show n+4-3=n+1 by omega,show n+4-4=n by omega]
  have shift (k l : ℕ) (S : ℚ⟦X⟧) (hk : n+4=l+k) :
      coeff (n+4) (X^k*S)=coeff l S := hk ▸ coeff_X_pow_mul S k l
  have shift₁ (S : ℚ⟦X⟧) : coeff (n+4) (X*S)=coeff (n+3) S := by
    simpa only [pow_one] using shift 1 (n+3) S rfl
  have h := congrArg (coeff (n+4)) differential
  simp only [map_add,map_zero,shift₁,
    shift 2 (n+2) _ rfl,shift 3 (n+1) _ rfl,shift 4 n _ rfl,combine_coeff] at h
  simp only [c0,c1,c2,c3,c4,combine,Nat.reduceAdd,Int.cast_ofNat,Int.cast_neg,
    Nat.cast_add,Nat.cast_ofNat,Nat.cast_one] at h
  simp only [p0,p1,p2,p3,p4,Nat.cast_add,Nat.cast_ofNat]
  linear_combination (1/32768:ℚ)*h

theorem recurrence_of_normalized {S : ℚ⟦X⟧} (hs : Normalized S) (n : ℕ) (hn : 4 ≤ n) :
    recurrenceAt S n := normalized_unique hs ▸ recurrence n hn

#print axioms original_quotient
#print axioms normalized
#print axioms normalized_unique
#print axioms recurrence
end
end A387084

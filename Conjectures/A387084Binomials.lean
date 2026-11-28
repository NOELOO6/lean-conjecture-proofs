import Conjectures.A387084BinomialCertificate
import Mathlib.Data.Nat.Choose.Basic

/-! # Identifying the binomial input series in A387084 -/

namespace A387084
open PowerSeries BinomialCertificate
open scoped PowerSeries
noncomputable section

private def candidate : ℚ⟦X⟧ := g*z^2

/-- The generating series B has coefficient binomial(5n,n), as in OEIS A001449. -/
def B : ℚ⟦X⟧ := mk fun n => (Nat.choose (5*n) n : ℚ)

private theorem differential :
    combine (iter candidate) 0 c0 + X*combine (iter candidate) 0 c1 = 0 := by
  have hW : D 4 = 4*ev (((0:ℕ):Poly)*Q) := by simp only [Nat.cast_zero,zero_mul,map_zero,mul_zero]; exact D.map_natCast 4
  have hs : 4*candidate=ev seed := by
    simp only [candidate,ev,seed,map_sub,map_mul,map_pow,map_ofNat,map_one,Polynomial.aeval_X]
    linear_combination four_g
  have h := congrArg ev certificate
  simp only [map_add,map_zero] at h
  rw [← clear_shift 4 candidate 0 0 1 c0 hW hs, ← clear_shift 4 candidate 0 1 0 c1 hW hs] at h
  have four_ne : (4:ℚ⟦X⟧) ≠ 0 := by
    intro hf
    have := congrArg (constantCoeff (R := ℚ)) hf
    norm_num [map_ofNat] at this
  apply mul_left_cancel₀ (a := ev denominator*4) (mul_ne_zero denom_ne four_ne)
  rw [mul_zero]
  simpa only [Nat.reduceAdd,pow_zero,pow_one,one_mul,mul_add,mul_assoc] using h

private theorem candidate_rec (n : ℕ) :
    (4*(n:ℚ)+4)*(4*n+3)*(4*n+2)*(4*n+1)*coeff (n+1) candidate =
      5*(5*n+4)*(5*n+3)*(5*n+2)*(5*n+1)*coeff n candidate := by
  have h := congrArg (coeff (n+1)) differential
  rw [map_add, ← pow_one (X : ℚ⟦X⟧),coeff_X_pow_mul,combine_coeff,combine_coeff,map_zero] at h
  simp only [c0,c1,combine,Nat.reduceAdd,Int.cast_ofNat,Int.cast_neg,
    Nat.cast_succ] at h
  linear_combination (1/4096:ℚ)*h

private theorem choose_rec (n : ℕ) :
    (4*(n:ℚ)+4)*(4*n+3)*(4*n+2)*(4*n+1)*(Nat.choose (5*(n+1)) (n+1):ℚ) =
      5*(5*n+4)*(5*n+3)*(5*n+2)*(5*n+1)*(Nat.choose (5*n) n:ℚ) := by
  have h₀ := Nat.choose_mul_factorial_mul_factorial (n := 5*n) (k := n) (by omega)
  have h₁ := Nat.choose_mul_factorial_mul_factorial (n := 5*(n+1)) (k := n+1) (by omega)
  rw [show 5*n-n=4*n by omega] at h₀
  rw [show 5*(n+1)-(n+1)=4*n+4 by omega,
    show 5*(n+1)=5*n+5 by omega] at h₁
  have h0 : (Nat.choose (5*n) n:ℚ)*n.factorial*(4*n).factorial=(5*n).factorial := by exact_mod_cast h₀
  have h1 : (Nat.choose (5*n+5) (n+1):ℚ)*(n+1).factorial*(4*n+4).factorial=(5*n+5).factorial := by
    exact_mod_cast h₁
  simp only [Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ] at h1
  rw [show 5*(n+1)=5*n+5 by omega]
  apply mul_left_cancel₀ (a := ((n:ℚ)+1)*n.factorial*(4*n).factorial) (by positivity)
  linear_combination h1 - (5*((n:ℚ)+1)*(5*n+4)*(5*n+3)*(5*n+2)*(5*n+1))*h0

theorem binomial_series : g*z^2 = B := by
  change candidate=B
  ext n
  rw [B,coeff_mk]
  induction n with
  | zero => norm_num [coeff_zero_eq_constantCoeff_apply,candidate,g_zero,z_zero]
  | succ n ih =>
    have hc := candidate_rec n
    rw [ih] at hc
    apply mul_left_cancel₀ (a := (4*(n:ℚ)+4)*(4*n+3)*(4*n+2)*(4*n+1)) (by positivity)
    exact hc.trans (choose_rec n).symm

#print axioms binomial_series
end
end A387084

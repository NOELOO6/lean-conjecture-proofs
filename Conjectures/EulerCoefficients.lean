module

public import Conjectures.EulerShiftBasis

/-! # Parity and integrality for Euler polynomial coefficients

Averaging (x(x−1))ᵐ at x and x+1 gives a monic polynomial in x²
with integer coefficients. Triangular elimination in this family
constructs each even-indexed Euler polynomial over the integers.
-/

@[expose] public section
namespace Conjectures.EulerTriangle
open Polynomial Finset
noncomputable section

theorem euler_coeff_bound (n k : ℕ) (h : n<k) : (euler n).coeff k=0 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [euler,coeff_sub,coeff_X_pow,if_neg (by omega),coeff_C_mul,finsetSum_coeff]
    simp only [coeff_C_mul]
    have z (j : Fin n) : (euler j.val).coeff k=0 := ih j.val j.isLt (by omega)
    simp [z]

theorem coeff_parity (n k : ℕ) (h : n%2=k%2) :
    (euler n).coeff k=if k=n then 1 else 0 := by
  have e := congrArg (fun p : Poly => p.coeff k) (mirror_identity n)
  have neg : (-X:Poly)=C (-1:ℚ)*X := by simp
  simp only [coeff_add,coeff_C_mul,neg,comp_C_mul_X_coeff] at e
  rw [show (2:Poly)=C (2:ℚ) from (C_ofNat 2).symm,coeff_C_mul,coeff_X_pow] at e
  by_cases he : Even n
  · have hk : Even k := Nat.even_iff.mpr (by have := Nat.even_iff.mp he; omega)
    rw [he.neg_one_pow,hk.neg_one_pow] at e
    split <;> split at e <;> first | omega | linarith
  · have hn : Odd n := Nat.odd_iff.mpr (by rw [Nat.even_iff] at he; omega)
    have hk : Odd k := Nat.odd_iff.mpr (by have := Nat.odd_iff.mp hn; omega)
    rw [hn.neg_one_pow,hk.neg_one_pow] at e
    split <;> split at e <;> first | omega | linarith

theorem euler_top (n : ℕ) : (euler n).coeff n=1 := by simp [coeff_parity n n rfl]

def integerPolys : Subring Poly := (mapRingHom (Int.castRingHom ℚ)).range
theorem integer_coeff {p : Poly} (h : p∈integerPolys) (k : ℕ) : ∃ z : ℤ, (z:ℚ)=p.coeff k := by
  obtain ⟨q,rfl⟩ := h
  exact ⟨q.coeff k,by simp⟩

private def term (n j : ℕ) : Poly :=
  if Even (n-j) then C (n.choose j:ℚ)*X^(n+j) else 0
private def quad (n : ℕ) : Poly := (X*(X-1))^n

private theorem binom (n : ℕ) (c : ℚ) : ((X+C c:Poly)^n)=
    ∑ j∈range (n+1), C ((n.choose j:ℚ)*c^(n-j))*X^j := by
  rw [add_pow]
  apply sum_congr rfl
  intro j _
  simp only [map_mul,map_pow,C_eq_natCast]
  ring

private theorem quad_twice (n : ℕ) :
    twice (quad n)=2*((X:Poly)^(2*n)+∑ j : Fin n,term n j) := by
  have eq : twice (quad n)=X^n*((X+C (1:ℚ))^n+(X+C (-1:ℚ))^n) := by
    change (((X*(X-1):Poly)^n).comp (X+1)+(X*(X-1))^n)=_
    rw [pow_comp,mul_comp,X_comp,sub_comp,X_comp,one_comp,add_sub_cancel_right]
    simp only [C_1,map_neg,mul_pow,sub_eq_add_neg]
    ring
  rw [eq,binom,binom,←sum_add_distrib,mul_sum]
  have single (j : ℕ) :
      X^n*(C ((n.choose j:ℚ)*1^(n-j))*X^j+C ((n.choose j:ℚ)*(-1)^(n-j))*X^j)=2*term n j := by
    by_cases h : Even (n-j)
    · simp only [h.neg_one_pow,one_pow,mul_one,term,h,if_true,pow_add]; ring
    · have o : Odd (n-j) := Nat.odd_iff.mpr (by rw [Nat.even_iff] at h; omega)
      simp only [o.neg_one_pow,one_pow,mul_one,mul_neg_one,map_neg,term,h,if_false]; ring
  simp_rw [single]
  rw [←mul_sum,sum_range_succ,Fin.sum_univ_eq_sum_range]
  simp [term,two_mul,add_comm]

theorem even_integral (n : ℕ) : euler (2*n)∈integerPolys := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    let correction := ∑ j : Fin n, (if Even (n-j.val) then
      C (n.choose j.val:ℚ)*euler (n+j.val) else 0)
    have hc : ∀ j : Fin n, (if Even (n-j.val) then C (n.choose j.val:ℚ)*euler (n+j.val) else 0)∈integerPolys := by
      intro j
      split
      next he =>
        apply integerPolys.mul_mem
        · exact ⟨C (n.choose j:ℤ),by simp⟩
        · have par := Nat.even_iff.mp he
          have hj := j.isLt
          have e : n+j.val=2*((n+j.val)/2) := by omega
          rw [e]
          exact ih ((n+j.val)/2) (by omega)
      next => exact integerPolys.zero_mem
    have hcor : twice correction=2*∑ j : Fin n,term n j.val := by
      rw [show twice correction=∑ j : Fin n,twice (if Even (n-j.val) then C (n.choose j.val:ℚ)*euler (n+j.val) else 0) from twice_sum _ _,mul_sum]
      apply sum_congr rfl
      intro j _
      by_cases h : Even (n-j.val)
      · rw [if_pos h,twice_scale,euler_eq,term,if_pos h]; ring
      · simp [h,term,twice]
    have eq : euler (2*n)=quad n-correction := by
      apply twice_inj
      rw [euler_eq,twice_sub,quad_twice,hcor]; ring
    rw [eq]
    apply integerPolys.sub_mem
    · exact ⟨(X*(X-1):ℤ[X])^n,by simp [quad]⟩
    · exact integerPolys.sum_mem (fun j _ => hc j)

end
end Conjectures.EulerTriangle

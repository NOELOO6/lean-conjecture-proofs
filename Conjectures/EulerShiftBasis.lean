module

public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Lemmas
public import Mathlib.Algebra.Polynomial.Eval.Degree
public import Mathlib.Tactic

/-! # Euler polynomials from their defining translation identity

Twice the averaging operator sends p(x) to p(x+1)+p(x).
It preserves degree over the rationals. Its inverse on the monomials
gives the Euler polynomials, with reflection and parity obtained by
uniqueness of this identity.
-/

@[expose] public section
namespace Conjectures.EulerTriangle
open Polynomial Finset
noncomputable section

abbrev Poly := ℚ[X]
def twice (p : Poly) := p.comp (X+1)+p

theorem twice_add (p q : Poly) : twice (p+q)=twice p+twice q := by simp [twice,add_comp]; ring
theorem twice_sub (p q : Poly) : twice (p-q)=twice p-twice q := by simp [twice,sub_comp]; ring
theorem twice_scale (a : ℚ) (p : Poly) : twice (C a*p)=C a*twice p := by
  simp [twice,mul_comp,mul_add]
theorem twice_sum {ι : Type*} (s : Finset ι) (f : ι → Poly) :
    twice (∑ j∈s,f j)=∑ j∈s,twice (f j) := by simp [twice,sum_add_distrib]

theorem shift_top (p : Poly) :
    (p.comp (X+1)).coeff p.natDegree=p.leadingCoeff := by
  have a : (X+1 : Poly).natDegree=1 := by simpa using (natDegree_X_add_C (1:ℚ))
  have b : (X+1 : Poly).leadingCoeff=1 := by simpa using (monic_X_add_C (1:ℚ)).leadingCoeff
  have e := leadingCoeff_comp (p:=p) (q:=(X+1 : Poly)) (by omega : (X+1 : Poly).natDegree≠0)
  rw [b,one_pow,mul_one,←coeff_natDegree,natDegree_comp,a,mul_one] at e
  exact e

theorem twice_inj : Function.Injective twice := by
  intro p q h
  have z : twice (p-q)=0 := by rw [twice_sub,h,sub_self]
  have e := congrArg (fun r : Poly => r.coeff (p-q).natDegree) z
  change ((p-q).comp (X+1)+(p-q)).coeff _=(0:Poly).coeff _ at e
  rw [coeff_add,shift_top,coeff_natDegree,coeff_zero] at e
  exact sub_eq_zero.mp (leadingCoeff_eq_zero.mp (by linarith))

def euler (n : ℕ) : Poly :=
  X^n-C (1/2:ℚ)*∑ j : Fin n,C (n.choose j:ℚ)*euler j
termination_by n

theorem shift_power (n : ℕ) : ((X+1 : Poly)^n)=
    X^n+∑ j : Fin n,C (n.choose j:ℚ)*(X:Poly)^j.val := by
  rw [Fin.sum_univ_eq_sum_range (fun j => C (n.choose j:ℚ)*(X:Poly)^j)]
  have a := add_pow (X:Poly) 1 n
  rw [sum_range_succ] at a
  simpa [mul_comm,add_comm] using a

theorem euler_eq (n : ℕ) : twice (euler n)=2*(X:Poly)^n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [euler,twice_sub,twice_scale,twice_sum]
    simp only [twice_scale,ih _ (Fin.isLt _)]
    have e : (∑ j : Fin n, C (n.choose j:ℚ)*(2*X^j.val))=
        (2:Poly)*∑ j : Fin n,C (n.choose j:ℚ)*X^j.val := by
      rw [mul_sum]; apply sum_congr rfl; intro j _; ring
    rw [e]
    unfold twice
    rw [pow_comp,X_comp,shift_power]
    have half : (C (1/2:ℚ):Poly)*2=1 := by
      rw [show (2:Poly)=C (2:ℚ) from (C_ofNat 2).symm,←C_mul]
      norm_num
    linear_combination -(∑ j : Fin n,C (n.choose j:ℚ)*(X:Poly)^j.val)*half

theorem euler_reflect (n : ℕ) : (euler n).comp (1-X)=C ((-1:ℚ)^n)*euler n := by
  apply twice_inj
  rw [twice_scale,euler_eq]
  have e := congrArg (fun r : Poly => r.comp (-X)) (euler_eq n)
  simp only [twice,add_comp,comp_assoc,X_comp,one_comp,mul_comp,pow_comp,
    neg_comp,add_comm (-X:Poly) 1,←sub_eq_add_neg,ofNat_comp] at e
  unfold twice
  rw [comp_assoc,sub_comp,one_comp,X_comp,show (1-(X+1):Poly)= -X by ring,add_comm]
  convert e using 1
  simp only [neg_eq_neg_one_mul (X:Poly),mul_pow,map_pow,map_neg,map_one]
  ring

theorem mirror_identity (n : ℕ) :
    C ((-1:ℚ)^n)*(euler n).comp (-X)+euler n=2*(X:Poly)^n := by
  have h := congrArg (fun r : Poly => r.comp (-X)) (euler_reflect n)
  simp only [comp_assoc,sub_comp,one_comp,X_comp,sub_neg_eq_add,mul_comp,C_comp] at h
  rw [←h,add_comm (1:Poly) X]
  exact euler_eq n

end
end Conjectures.EulerTriangle

module

public import Conjectures.RadicalFourierWeights

/-! # Fourier spectrum of one period of the source power series -/
@[expose] public section
namespace Conjectures.RadicalCyclotomics
open Finset Polynomial
open scoped Classical
noncomputable section

def periodPoly (n : ℕ) : ℂ[X] :=
  ∑ j∈range n,C (weight (n.gcd (j+1)):ℂ)*X^(j+1)

def periodDen (n : ℕ) : ℂ[X] := 1-X^n

def seriesRat (n : ℕ) : RatFunc ℂ :=
  algebraMap ℂ[X] (RatFunc ℂ) (periodPoly n)/algebraMap ℂ[X] (RatFunc ℂ) (periodDen n)

/-- The OEIS gives P(1,x)=1-x. For n>1 its listed denominator is monic. -/
def sourcePoly (n : ℕ) : ℂ[X] := if n=1 then -(seriesRat n).denom else (seriesRat n).denom

theorem geom_period (n : ℕ) (v : ℂ) (hv : v^n=1) :
    (∑ j∈range n,v^(j+1))=if v=1 then (n:ℂ) else 0 := by
  by_cases h : v=1
  · simp [h]
  · rw [if_neg h]
    have eqn := geom_sum_mul v n
    rw [hv,sub_self] at eqn
    have z := (mul_eq_zero.mp eqn).resolve_right (sub_ne_zero.mpr h)
    simp_rw [pow_succ];rw [←sum_mul,z,zero_mul]

theorem spectrum (n : ℕ) (hn : n≠0) (z : ℂ) (hz : z^n=1) :
    (periodPoly n).eval z=if IsPrimitiveRoot z (radical n) then (parity n:ℂ)*n else 0 := by
  classical
  let R := primitiveRoots (radical n) ℂ
  have zz : z≠0 := by intro he;rw [he,zero_pow hn] at hz;exact zero_ne_one hz
  have un (u : ℂ) (hu : u∈R) : u^n=1 := by
    exact ((isPrimitiveRoot_of_mem_primitiveRoots hu).pow_eq_one_iff_dvd n).mpr (rad_dvd n)
  simp only [periodPoly,eval_finsetSum,eval_mul,eval_C,eval_pow,eval_X]
  simp_rw [weight_ram n _ hn,ram,mul_assoc]
  rw [←mul_sum]
  simp_rw [sum_mul,←mul_pow]
  rw [sum_comm]
  have geom (u : ℂ) (hu : u∈R) : (∑ j∈range n,(u*z)^(j+1))=if u=z⁻¹ then (n:ℂ) else 0 := by
    rw [geom_period _ _ (by rw [mul_pow,un _ hu,hz,one_mul])]
    simp only [mul_eq_one_iff_eq_inv₀ zz]
  rw [sum_congr rfl geom]
  have inv : z⁻¹∈R ↔ IsPrimitiveRoot z (radical n) := by
    rw [mem_primitiveRoots (rad_pos n),IsPrimitiveRoot.inv_iff]
  by_cases hp : IsPrimitiveRoot z (radical n) <;> simp [hp,inv]

end
end Conjectures.RadicalCyclotomics

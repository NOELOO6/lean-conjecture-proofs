/-
Powers of two in a squared-substitution series

Which congruence is forced on the coefficients of Hanna’s compositional functional
equation?

Paul D. Hanna conjectured a congruence for the coefficients of the integral series
satisfying A(A(x)²)(1−2A(x)) = xA(x), with constant term zero and linear coefficient one.
For every n ≥ 2 the coefficient is 2 modulo 4 exactly when n−1 is a power of two, and 0
otherwise. The OEIS comment includes n = 1 in its second clause. The prescribed linear
coefficient 1 gives the exception at that index.

Lean constructs the unique integral solution by writing A = xU and showing that each
fixed-point iteration determines another coefficient. Modulo four the normalized solution
is 1 + 2D, where D is the indicator series of the powers of two. The identity D(x) = x +
D(x²) verifies the functional equation in every degree. The proof checks the exact
coefficientwise formulation submitted by @Volkopat.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A372527.md
-/

module

public import Conjectures.SquaredSubstitutionSeries
public import Mathlib.Data.ZMod.Basic

/-! # The coefficients of Hanna's squared-substitution series modulo four

The normalized solution over ℤ/4ℤ is 1 + 2 times the indicator series
of powers of two. The constant and linear terms of the original series
are treated separately.
-/

@[expose] public section
namespace Conjectures.SquaredSubstitution
open PowerSeries Reversion
open scoped PowerSeries
noncomputable section
open Classical

abbrev ModFour := S (ZMod 4)
def dyadic (n : ℕ) := ∃ k : ℕ, n=2^k
def indicator : ModFour := mk fun n => if dyadic n then 1 else 0
abbrev doubleArg := expand (R:=ZMod 4) 2 (by decide)

theorem dyadic_double (m : ℕ) : dyadic (2*m) ↔ dyadic m := by
  constructor
  · rintro ⟨k,h⟩;cases k with
    | zero => simp at h
    | succ k => use k;rw [pow_succ] at h;omega
  · rintro ⟨k,rfl⟩;exact ⟨k+1,by ring⟩

theorem dyadic_odd {n : ℕ} (h : ¬2∣n) : dyadic n ↔ n=1 := by
  constructor
  · rintro ⟨k,rfl⟩
    cases k with
    | zero => simp
    | succ k => rw [pow_succ] at h;exact (h (dvd_mul_left _ _)).elim
  · rintro rfl;exact ⟨0,rfl⟩

theorem indicator_eq : indicator=X+doubleArg indicator := by
  ext n
  rw [map_add,coeff_X]
  by_cases h : 2∣n
  · obtain ⟨m,rfl⟩:=h
    rw [coeff_expand_mul]
    simp only [indicator,coeff_mk,dyadic_double,show 2*m≠1 by omega,if_false,zero_add]
  · rw [coeff_expand_of_not_dvd _ _ _ h]
    simp only [indicator,coeff_mk,dyadic_odd h,add_zero]

def candidate : ModFour := 1+2*indicator

theorem four_zero : (4:ModFour)=0 := by
  simpa only [map_ofNat,map_zero] using congrArg (C (R:=ZMod 4)) (show (4:ZMod 4)=0 by decide)

theorem candidate_square : candidate^2=1 := by
  unfold candidate
  linear_combination (indicator+indicator^2)*four_zero

theorem candidate_one : constantCoeff candidate=1 := by
  have nz : ¬dyadic 0 := by rintro ⟨k,h⟩;have := Nat.two_pow_pos k;omega
  have z : constantCoeff indicator=0 := by rw [← coeff_zero_eq_constantCoeff_apply,indicator,coeff_mk,if_neg nz]
  simp [candidate,z]

theorem candidate_solves : candidate*factor candidate=1 := by
  have xi : inner candidate=X^2 := by rw [inner,candidate_square,mul_one]
  have hs : HasSubst ((X:ModFour)^2) := HasSubst.of_constantCoeff_zero' (by simp)
  have comp : subst ((X:ModFour)^2) candidate=1+2*doubleArg indicator := by
    rw [← expand_apply 2 (by decide)]
    simp only [candidate,map_add,map_one,map_mul,map_ofNat]
  rw [factor,xi,comp]
  unfold candidate
  let d:=doubleArg indicator
  have h : indicator=X+d := indicator_eq
  change (1+2*indicator)*((1+2*d)*(1-2*X*(1+2*indicator)))=1
  rw [h]
  ring_nf
  all_goals simp [show (4:ModFour)=0 from four_zero,
    show (8:ModFour)=0 by linear_combination 2*four_zero,
    show (16:ModFour)=0 by linear_combination 4*four_zero,
    show (24:ModFour)=0 by linear_combination 6*four_zero,
    show (32:ModFour)=0 by linear_combination 8*four_zero]

theorem residue {A : PS ℤ} (ha : defines A) (n : ℕ) (hn : 2≤n) :
    ((coeff n A : ℤ) : ZMod 4)=if ∃k : ℕ,n=2^k+1 then 2 else 0 := by
  obtain ⟨u,rfl,hu,he⟩:=series_to_unit ha
  rw [solution_unique hu he]
  obtain ⟨m,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (show n≠0 by omega)
  have pos : m≠0 := by omega
  rw [coeff_succ_X_mul]
  let φ : ℤ →+* ZMod 4 := Int.castRingHom _
  change φ (coeff m (solution ℤ))=_
  rw [← coeff_map,map_solution,←solution_unique candidate_one candidate_solves]
  have twice : (2:ModFour)*indicator=indicator+indicator := by ring
  rw [candidate,twice]
  simp only [map_add,coeff_one,if_neg pos,zero_add,indicator,coeff_mk]
  by_cases h : dyadic m
  · obtain ⟨k,hk⟩:=h
    have a : dyadic m := ⟨k,hk⟩
    have b : ∃ k : ℕ,m.succ=2^k+1 := ⟨k,by omega⟩
    simp only [if_pos a,if_pos b]
    norm_num
  · rw [if_neg h,if_neg (by rintro ⟨k,hk⟩;exact h ⟨k,by omega⟩),add_zero]

/-- The unqualified positive-index version in the OEIS comment fails at n = 1. -/
theorem degree_one_exception : ∃ A : PS ℤ, defines A ∧
    (¬∃ k : ℕ, 1=2^k+1) ∧ ((coeff 1 A : ℤ) : ZMod 4)≠0 := by
  obtain ⟨A,h,_⟩:=exactly_one
  refine ⟨A,h,?_,?_⟩
  · rintro ⟨k,e⟩;have := Nat.two_pow_pos k;omega
  · rw [h.2.1];decide

end
end Conjectures.SquaredSubstitution

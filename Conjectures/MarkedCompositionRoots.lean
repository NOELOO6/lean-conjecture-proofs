module

public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Tactic

/-! # The poles of weakly increasing marked compositions

For j letters the poles in the variable 1−x are the j roots of 1/2.
Their moduli distinguish the alphabet sizes. Within an alphabet the
positive real root is uniquely closest to 1.
-/
@[expose] public section
namespace Conjectures.MarkedComposition
open Finset Complex
noncomputable section

def radius (j : ℕ) : ℝ := (1/2:ℝ)^(1/(j:ℝ))
def unity (j : ℕ) : ℂ := Complex.exp (2*Real.pi*Complex.I/j)
def root (j r : ℕ) : ℂ := (radius j:ℂ)*unity j^r
def mode (j r : ℕ) : ℂ := (1-root j r)⁻¹

theorem radius_pos (j : ℕ) : 0 < radius j := Real.rpow_pos_of_pos (by norm_num) _

theorem radius_lt {j : ℕ} (hj : 0 < j) : radius j < 1 :=
  Real.rpow_lt_one (by norm_num) (by norm_num) (by positivity)

theorem radius_strict {j k : ℕ} (hj : 0 < j) (h : j < k) : radius j < radius k :=
  Real.rpow_lt_rpow_of_exponent_gt (by norm_num) (by norm_num)
    (one_div_lt_one_div_of_lt (by exact_mod_cast hj) (by exact_mod_cast h))

theorem radius_power {j : ℕ} (hj : 0 < j) : radius j^j=1/2 := by
  rw [radius,←Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 1/2)]
  have h : (j:ℝ)≠0 := by positivity
  simp [h]

theorem primitive {j : ℕ} (hj : 0 < j) : IsPrimitiveRoot (unity j) j :=
  Complex.isPrimitiveRoot_exp j hj.ne'

theorem norm_root {j : ℕ} (hj : 0 < j) (r : ℕ) : ‖root j r‖=radius j := by
  simp [root,norm_mul,norm_pow,(primitive hj).norm'_eq_one hj.ne',abs_of_pos (radius_pos j)]

theorem root_power {j : ℕ} (hj : 0 < j) (r : ℕ) : root j r^j=(1/2:ℂ) := by
  have h : (radius j:ℂ)^j=(1/2:ℂ) := by rw [←Complex.ofReal_pow,radius_power hj];norm_num
  rw [root,mul_pow,←pow_mul,Nat.mul_comm,pow_mul,(primitive hj).pow_eq_one,h]
  simp

theorem root_ne_one {j : ℕ} (hj : 0 < j) (r : ℕ) : root j r≠1 := by
  intro h
  have e := norm_root hj r
  rw [h,norm_one] at e
  linarith [radius_lt hj]

theorem root_ne_zero {j : ℕ} (hj : 0 < j) (r : ℕ) : root j r≠0 := by
  intro h
  have e := norm_root hj r
  rw [h,norm_zero] at e
  linarith [radius_pos j]

theorem mode_ne_zero {j : ℕ} (hj : 0 < j) (r : ℕ) : mode j r≠0 := by
  simp [mode,sub_ne_zero.mpr (root_ne_one hj r).symm]

theorem root_inj {j k r s : ℕ} (hj : 0 < j) (hk : 0 < k) (hr : r < j) (hs : s < k)
    (e : root j r=root k s) : j=k ∧ r=s := by
  have er : radius j=radius k := by simpa only [norm_root hj,norm_root hk] using congrArg norm e
  have h : j=k := by
    rcases lt_trichotomy j k with a|a|a
    · exact False.elim ((radius_strict hj a).ne er)
    · exact a
    · exact False.elim ((radius_strict hk a).ne er.symm)
  subst k
  refine ⟨rfl,(primitive hj).pow_inj hr hs ?_⟩
  apply mul_left_cancel₀ (a:=(radius j:ℂ)) (by exact_mod_cast (radius_pos j).ne')
  exact e

theorem sum_root_power {j m : ℕ} (hj : 0 < j) (hm : 0 < m) (hle : m ≤ j) :
    (∑ r∈range j, root j r^m) = if m=j then (j:ℂ)/2 else 0 := by
  by_cases h : m=j
  · subst m;simp [root_power hj];ring
  · have hz : unity j^m≠1 := by
      intro hur
      exact h (le_antisymm hle (Nat.le_of_dvd hm (((primitive hj).pow_eq_one_iff_dvd m).mp hur)))
    have eq : (unity j^m)^j=1 := by
      rw [←pow_mul,Nat.mul_comm,pow_mul,(primitive hj).pow_eq_one,one_pow]
    have g := geom_sum_mul (unity j^m) j
    rw [eq,sub_self,mul_eq_zero] at g
    have gs := g.resolve_right (sub_ne_zero.mpr hz)
    have er (r : ℕ) : root j r^m=(radius j:ℂ)^m*(unity j^m)^r := by
      rw [root,mul_pow,←pow_mul,←pow_mul,Nat.mul_comm]
    simp_rw [er]
    rw [←mul_sum,gs,mul_zero,if_neg h]

end
end Conjectures.MarkedComposition

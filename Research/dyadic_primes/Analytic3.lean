import Convol3
import Num3
import Mathlib.Algebra.Order.Floor.Semifield

open Finset Real ArithmeticFunction
namespace ProgressionEstimate
noncomputable section

abbrev scalar (j : Fin 75) : ℝ := (weight j:ℝ)

def prodLog (N s : ℕ) : ℝ := logAP 3 s (count N s)
def form (X a : ℕ) : ℝ := ∑ j : Fin 75, scalar j * prodLog (X / scale j) (a * shift j % 3)
def mainCoeff : ℝ := (∑ j : Fin 75, -(idx j:ℝ)*Real.log (scale j)) / 3

theorem shifted_unit {a : ℕ} (ha : a.Coprime 3) (j : Fin 75) :
    (a*shift j%3).Coprime 3 := (cop_mod _).2 (ha.mul_left (scale_spec j).2.2.1)

theorem scaled_error {X : ℕ} (j : Fin 75) (hX : 65536 ≤ X) {s : ℕ} (hs : 0<s) (hu : s<3) :
    |prodLog (X/scale j) s - H ((X:ℝ)/scale j)/3| ≤ (18/256:ℝ)*√(X:ℝ) := by
  have hi := (scale_spec j).1
  have hi1 : (1:ℝ) ≤ scale j := by exact_mod_cast hi
  have hi0 : (0:ℝ) < scale j := by exact_mod_cast hi
  have hix : (scale j:ℝ) ≤ X := by exact_mod_cast (le_trans (scale_spec j).2.1 hX)
  have he : ⌊(X:ℝ)/scale j⌋₊ = X/scale j := by rw [Nat.floor_div_natCast,Nat.floor_natCast]
  apply progression_error (s:=s)
  · exact_mod_cast hX
  · exact (one_le_div hi0).2 hix
  · exact div_le_self (by positivity) hi1
  · simpa only [he] using Nat.floor_le (show 0≤(X:ℝ)/scale j by positivity)
  · simpa only [he] using Nat.lt_floor_add_one ((X:ℝ)/scale j)
  · omega
  · omega

theorem main_lower : 95720 ≤ mainCoeff := by
  have h2 : (69/100:ℝ) ≤ Real.log 2 := by
    have hn : (1/2:ℝ) ≤ (9931/10000:ℝ)^100 := by norm_num
    have hh := Real.log_le_log (by norm_num : (0:ℝ)<1/2) hn
    rw [Real.log_div (by norm_num) (by norm_num),Real.log_one,Real.log_pow] at hh
    linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<9931/10000)]
  have hrow (j : Fin 75) : (logScore j:ℝ)*Real.log 2 ≤ 512*(-(idx j:ℝ)*Real.log (scale j)) := by
    obtain ⟨hp,_,_,_,hl,hu⟩ := scale_spec j
    have hpos : (0:ℝ)<scale j := by exact_mod_cast hp
    have h₁ := Real.log_le_log (show (0:ℝ)<2^loexp j by positivity) (show (2:ℝ)^loexp j ≤ (scale j:ℝ)^512 by exact_mod_cast hl)
    have h₂ := Real.log_le_log (show (0:ℝ)<(scale j:ℝ)^512 by positivity) (show (scale j:ℝ)^512 ≤ (2:ℝ)^(loexp j+1) by exact_mod_cast hu)
    rw [Real.log_pow,Real.log_pow] at h₁ h₂
    by_cases h : 0 < idx j
    · have h' : (0:ℝ) ≤ idx j := by exact_mod_cast h.le
      simp only [logScore,if_pos h,Int.cast_mul,Int.cast_neg,Int.cast_add,Int.cast_natCast,Int.cast_one]
      push_cast at h₁ h₂; nlinarith only [mul_le_mul_of_nonneg_left h₂ h']
    · have h' : 0 ≤ -(idx j:ℝ) := by exact_mod_cast (neg_nonneg.mpr (le_of_not_gt h))
      simp only [logScore,if_neg h,add_zero,Int.cast_mul,Int.cast_neg,Int.cast_natCast]
      push_cast at h₁; nlinarith only [mul_le_mul_of_nonneg_left h₁ h']
  have hs := sum_le_sum (s:=univ) (fun j (_ : j∈(univ : Finset (Fin 75))) => hrow j)
  rw [← sum_mul,← mul_sum] at hs
  have hsc : (213082894:ℝ) ≤ ∑ j : Fin 75, (logScore j:ℝ) := by exact_mod_cast logScore_sum
  have hq := mul_le_mul_of_nonneg_right hsc (Real.log_nonneg (by norm_num : (1:ℝ)≤2))
  unfold mainCoeff; linarith only [hs,hq,h2]

theorem scalar_abs : ∑ j : Fin 75, |scalar j| ≤ 34000000 := by exact_mod_cast weight_sum

theorem form_lower {X a : ℕ} (hX : 65536≤X) (ha : a.Coprime 3) :
    95720*(X:ℝ) - 34000000*((18/256:ℝ)*√X) ≤ form X a := by
  have hx : (0:ℝ)<X := by exact_mod_cast (show 0<X by omega)
  let err : ℝ := (18/256)*√X
  have herr : 0≤err := by dsimp [err]; positivity
  have row (j : Fin 75) : scalar j * (H ((X:ℝ)/scale j)/3) - |scalar j| * err ≤
      scalar j * prodLog (X/scale j) (a*shift j%3) := by
    have he := scaled_error j hX (unit_pos (shifted_unit ha j)) (Nat.mod_lt _ (by decide))
    have hv := mul_le_mul_of_nonneg_left he (abs_nonneg (scalar j))
    rw [← abs_mul,mul_sub] at hv
    dsimp only [err]; linarith only [(abs_le.mp hv).1]
  have calcrow (j : Fin 75) : scalar j * (H ((X:ℝ)/scale j)/3) =
      (idx j:ℝ)*(H X/3) + (X:ℝ)/3*(-(idx j:ℝ)*Real.log (scale j)) := by
    have hi : (0:ℝ)<scale j := by exact_mod_cast (scale_spec j).1
    simp only [scalar,weight,Int.cast_mul,Int.cast_natCast,H,Real.log_div hx.ne' hi.ne']
    field_simp; ring
  have hs := sum_le_sum (s:=univ) (fun j (_ : j∈(univ : Finset (Fin 75))) => row j)
  rw [sum_sub_distrib,← sum_mul] at hs
  simp_rw [calcrow] at hs
  rw [sum_add_distrib,← sum_mul,← mul_sum] at hs
  have hz : (∑ j : Fin 75, (idx j:ℝ))=0 := by exact_mod_cast density_zero
  rw [hz,zero_mul,zero_add] at hs
  change _ ≤ form X a at hs
  have hm := mul_le_mul_of_nonneg_right main_lower hx.le
  have ha' := mul_le_mul_of_nonneg_right scalar_abs herr
  unfold mainCoeff at hm
  dsimp only [err] at *; linarith only [hs,hm,ha']
end
end ProgressionEstimate

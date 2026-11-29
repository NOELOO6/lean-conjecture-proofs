module

public import Conjectures.HarmonicBlockLimit

/-! # Certified rational approximations to the logarithms in A356015 -/

@[expose] public section
namespace Conjectures.FactorialAverages
open Finset

def logPiece (j k : ℕ) : ℚ := 2*(1/(2*k+1:ℚ))*(1/(2*j+1:ℚ))^(2*k+1)
def logCut (j : ℕ) : ℚ := ∑ k∈range 12,logPiece j k

theorem log_expansion (j : ℕ) (hj : 0 < j) : HasSum (fun k => (logPiece j k:ℝ)) (Real.log (1+(j:ℝ)⁻¹)) := by
  convert Real.hasSum_log_one_add_inv (by exact_mod_cast hj : (0:ℝ)<j) using 1
  funext k
  simp [logPiece]

private theorem piece_pos (j k : ℕ) : 0 ≤ (logPiece j k:ℝ) := by unfold logPiece;positivity

private theorem piece_tail (j k : ℕ) (hj : 0 < j) :
    (logPiece j (k+12):ℝ) ≤ (2*(1/3:ℝ)^25)*(1/9:ℝ)^k := by
  have jj : (1:ℝ) ≤ j := by exact_mod_cast hj
  have r : 1/(2*j+1:ℝ) ≤ 1/3 := by apply one_div_le_one_div_of_le (by norm_num);linarith
  have scale : 1/(2*(k+12)+1:ℝ) ≤ 1 := by
    apply (div_le_one (by positivity)).mpr
    have := Nat.cast_nonneg (α:=ℝ) k
    linarith
  unfold logPiece
  push_cast
  calc
    _ ≤ (2*1)*(1/3:ℝ)^(2*(k+12)+1) :=
      mul_le_mul (mul_le_mul_of_nonneg_left scale (by norm_num))
        (pow_le_pow_left₀ (by positivity) r _) (by positivity) (by norm_num)
    _ = _ := by
      rw [show 2*(k+12)+1=25+2*k by omega,pow_add,pow_mul]
      norm_num
      ring

theorem log_bounds (j : ℕ) (hj : 0 < j) :
    (logCut j:ℝ) ≤ Real.log (1+(j:ℝ)⁻¹) ∧
    Real.log (1+(j:ℝ)⁻¹) ≤ (logCut j:ℝ)+1/100000000000 := by
  have series := log_expansion j hj
  have sum := series.summable
  have lower:=sum.sum_le_tsum (range 12) (fun k _ => piece_pos j k)
  have tail:=(summable_nat_add_iff 12).mpr sum
  have geom : Summable (fun k : ℕ => (2*(1/3:ℝ)^25)*(1/9:ℝ)^k) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have bound:=tail.tsum_le_tsum (fun k => piece_tail j k hj) geom
  rw [tsum_mul_left,tsum_geometric_of_lt_one (by norm_num) (by norm_num)] at bound
  have eq := sum.sum_add_tsum_nat_add 12
  rw [series.tsum_eq] at eq lower
  simp only [logCut,Rat.cast_sum]
  constructor
  · exact lower
  · linarith

end Conjectures.FactorialAverages

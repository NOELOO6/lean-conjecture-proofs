/-
Simultaneous primorial derivative divisibility

What is the density of inputs divisible by three whose primorial encoding also has
arithmetic derivative divisible by three?

Karttunen observed a mean close to 1/18 for the indicator that both n and the arithmetic
derivative of the primorial-base encoding of n are divisible by three. Among six
consecutive arguments, only the first can satisfy both conditions. One third of those
first arguments qualify by equidistribution of the higher digits modulo three. The last
incomplete block contributes at most 6/N to the average.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A373598.md
-/

module

public import Conjectures.PrimorialDensity

/-! # Karttunen's simultaneous divisibility density of 1/18 -/
@[expose] public section
namespace Conjectures.PrimorialDerivative.Joint
open Finset Filter Topology
noncomputable section

def joint (n : ℕ) : ℝ := if 3∣n then characteristic n else 0

private def g (a : ZMod 3) (t : ℕ) := centered (score 2 t) a

private theorem six_sum (t : ℕ) :
    ∑ r∈range 6,joint (t*6+r)=(g 0 t+1)/3 := by
  rw [← Fin.sum_univ_eq_sum_range]
  have dd (r : ℕ) : 3∣6*t+r ↔ 3∣r := by omega
  simp_rw [joint,mul_comm t 6,six,dd]
  simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty,
    Fin.val_zero, Fin.val_succ]
  norm_num [g,centered,hit] <;> split_ifs <;> norm_num

private def rest (N : ℕ) : ℝ :=
  (∑ r∈range (N%6),joint (N/6*6+r))/N

private theorem rest_zero : Tendsto rest atTop (𝓝 0) := by
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le (g:=fun _ => (0:ℝ))
    (h:=fun N : ℕ => 6/(N:ℝ)) tendsto_const_nhds (tendsto_const_div_atTop_nhds_zero_nat 6)
  · intro N
    unfold rest
    apply div_nonneg _ (by positivity)
    apply sum_nonneg
    intro _ _
    unfold joint characteristic
    split_ifs <;> norm_num
  · intro N
    apply div_le_div_of_nonneg_right _ (by positivity)
    calc
      _  ≤  ∑ _r∈range (N%6),(1:ℝ) := by
        apply sum_le_sum
        intro _ _
        unfold joint characteristic
        split_ifs <;> norm_num
      _  ≤  (6:ℝ) := by simp; exact_mod_cast (show N%6 ≤ 6 by omega)

private theorem decompose (N : ℕ) (hN : 6  ≤  N) : average joint N =
    ((average (g 0) (N/6)+1)/3) *
      Conjectures.FactorialAverages.flRatio N 6+rest N := by
  have h : (0:ℝ) < ((N/6:ℕ):ℝ) := by exact_mod_cast (show 0 < N/6 by omega)
  have h' : (0:ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  unfold average
  rw [prefix_blocks joint N 6 (by decide)]
  simp_rw [six_sum]
  simp only [←sum_div,sum_add_distrib,sum_const,card_range,nsmul_eq_mul]
  unfold partialSum Conjectures.FactorialAverages.flRatio rest
  field_simp
  <;> ring

theorem main : Tendsto (average joint) atTop (𝓝 (1/18)) := by
  have D := Conjectures.FactorialAverages.div_atTop 6 (by decide)
  have h0 := (score_density 2 (by decide) 0).comp D
  have h := ((h0.add_const (1:ℝ)).div_const 3).mul
    (Conjectures.FactorialAverages.flRatio_limit 6 (by decide))
  have t := h.add rest_zero
  apply Tendsto.congr' _ (by convert t using 1 <;> norm_num)
  filter_upwards [eventually_ge_atTop 6] with N hN
  exact (decompose N hN).symm

end
end Conjectures.PrimorialDerivative.Joint

#print axioms Conjectures.PrimorialDerivative.Joint.main

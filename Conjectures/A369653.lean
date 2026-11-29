/-
The primorial arithmetic derivative has density 4/9

How often is the arithmetic derivative of the primorial-base encoding divisible by three?

Write n in mixed radix with bases 2, 3, 5, 7, … and use each digit as the exponent of its
prime. Antti Karttunen conjectured that the arithmetic derivative of the resulting
integer is divisible by three with asymptotic frequency 4/9. A digit 2 at prime 3 forces
divisibility and a digit 1 rules it out. For digit 0, the logarithmic derivative modulo
three is a weighted sum of the other digits. In each complete block, varying a digit of
large prime radix p visits the three residues with counts differing by at most one.
Controlling the incomplete final block proves uniformity and gives the claimed frequency.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A369653.md
-/

module

public import Conjectures.PrimorialDensity

/-! # Karttunen's 4/9 conjecture for the primorial-base arithmetic derivative -/
@[expose] public section
namespace Conjectures.PrimorialDerivative
open Finset Filter Topology
noncomputable section

private def g (a : ZMod 3) (t : ℕ) := centered (score 2 t) a

private theorem six_sum (t : ℕ) :
    ∑ r∈range 6,characteristic (t*6+r)=(g 0 t+g 1 t+8)/3 := by
  rw [← Fin.sum_univ_eq_sum_range]
  simp_rw [mul_comm t 6,six]
  simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty,
    Fin.val_zero, Fin.val_succ]
  norm_num [g,centered,hit] <;> split_ifs <;> norm_num

private def rest (N : ℕ) : ℝ :=
  (∑ r∈range (N%6),characteristic (N/6*6+r))/N

private theorem rest_zero : Tendsto rest atTop (𝓝 0) := by
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le (g:=fun _ => (0:ℝ))
    (h:=fun N : ℕ => 6/(N:ℝ)) tendsto_const_nhds (tendsto_const_div_atTop_nhds_zero_nat 6)
  · intro N
    unfold rest
    apply div_nonneg _ (by positivity)
    apply sum_nonneg
    intro _ _
    unfold characteristic
    split <;> norm_num
  · intro N
    apply div_le_div_of_nonneg_right _ (by positivity)
    calc
      _  ≤  ∑ _r∈range (N%6),(1:ℝ) := by
        apply sum_le_sum
        intro _ _
        unfold characteristic
        split <;> norm_num
      _  ≤  (6:ℝ) := by simp; exact_mod_cast (show N%6 ≤ 6 by omega)

private theorem decompose (N : ℕ) (hN : 6  ≤  N) : average characteristic N =
    ((average (g 0) (N/6)+average (g 1) (N/6)+8)/3) *
      Conjectures.FactorialAverages.flRatio N 6+rest N := by
  have h : (0:ℝ) < ((N/6:ℕ):ℝ) := by exact_mod_cast (show 0 < N/6 by omega)
  have h' : (0:ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  unfold average
  rw [prefix_blocks characteristic N 6 (by decide)]
  simp_rw [six_sum]
  simp only [←sum_div,sum_add_distrib,sum_const,card_range,nsmul_eq_mul]
  unfold partialSum Conjectures.FactorialAverages.flRatio rest
  field_simp
  <;> ring

theorem asymptotic_mean : Tendsto (average characteristic) atTop (𝓝 (4/9)) := by
  have D := Conjectures.FactorialAverages.div_atTop 6 (by decide)
  have h0 := (score_density 2 (by decide) 0).comp D
  have h1 := (score_density 2 (by decide) 1).comp D
  have h := (((h0.add h1).add_const (8:ℝ)).div_const 3).mul
    (Conjectures.FactorialAverages.flRatio_limit 6 (by decide))
  have t := h.add rest_zero
  apply Tendsto.congr' _ (by convert t using 1 <;> norm_num)
  filter_upwards [eventually_ge_atTop 6] with N hN
  exact (decompose N hN).symm

end
end Conjectures.PrimorialDerivative

import OMAReductions.R_Erdos101_erdos_101_R20_H2_R1_H2_R1

/-!
# Proof of `Erdos101.erdos_101.R20.H2.R1.H2.R1.H1`: Finite weighted averaging extraction

We prove `OMA.R_Erdos101_erdos_101_R20_H2_R1_H2_R1.H1`: if `|S| ≤ n ^ 2`, every `x ∈ S` has
weight `w x ≤ n`, and `α * n ^ 3 ≤ ∑ x ∈ S, w x` (`α > 0`, `n > 0`), then at least
`(α / 2) * n ^ 2` elements of `S` satisfy `(α / 2) * n ≤ w x`.

## Proof outline
Split `S` into `S_hi = S.filter (fun x => (α / 2) * n ≤ w x)` and its complement `S_lo`.
- On `S_hi`, every term satisfies `w x ≤ n`, so `∑ x ∈ S_hi, w x ≤ S_hi.card * n`.
- On `S_lo`, every term satisfies `w x < (α / 2) * n`, so
  `∑ x ∈ S_lo, w x ≤ S_lo.card * ((α / 2) * n) ≤ S.card * ((α / 2) * n) ≤ (α / 2) * n ^ 3`.
Combining both bounds with `α * n ^ 3 ≤ ∑ x ∈ S_hi + ∑ x ∈ S_lo` and cancelling `n > 0` yields
`(α / 2) * n ^ 2 ≤ S_hi.card`.
-/

namespace Erdos101R20WeightedAvg

open EuclideanGeometry Finset
open scoped BigOperators Classical

/-- Main proof of `OMA.R_Erdos101_erdos_101_R20_H2_R1_H2_R1.H1`. -/
theorem main_proof : OMA.R_Erdos101_erdos_101_R20_H2_R1_H2_R1.H1 := by
  intro α n S w hα hn hS_le hw_le hsum
  have hn_pos : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.mpr hn
  let P : ℝ² × ℝ² → Prop := fun x => (α / 2) * (n : ℝ) ≤ (w x : ℝ)
  let Shi : Finset (ℝ² × ℝ²) := S.filter P
  let Slo : Finset (ℝ² × ℝ²) := S.filter (fun x => ¬ P x)
  have hsplit : ∑ x ∈ S, (w x : ℝ) = (∑ x ∈ Shi, (w x : ℝ)) + (∑ x ∈ Slo, (w x : ℝ)) :=
    (Finset.sum_filter_add_sum_filter_not S P (fun x => (w x : ℝ))).symm
  have hhi_le : ∑ x ∈ Shi, (w x : ℝ) ≤ (Shi.card : ℝ) * (n : ℝ) := by
    calc
      ∑ x ∈ Shi, (w x : ℝ) ≤ ∑ _x ∈ Shi, (n : ℝ) := by
        refine Finset.sum_le_sum fun x hx => ?_
        exact_mod_cast hw_le x (Finset.mem_filter.mp hx).1
      _ = (Shi.card : ℝ) * (n : ℝ) := by rw [Finset.sum_const, nsmul_eq_mul]
  have hlo_le : ∑ x ∈ Slo, (w x : ℝ) ≤ (α / 2) * (n : ℝ) ^ 3 := by
    have h1 : ∑ x ∈ Slo, (w x : ℝ) ≤ (Slo.card : ℝ) * ((α / 2) * (n : ℝ)) := by
      calc
        ∑ x ∈ Slo, (w x : ℝ) ≤ ∑ _x ∈ Slo, ((α / 2) * (n : ℝ)) := by
          refine Finset.sum_le_sum fun x hx => ?_
          have hnot : ¬ (α / 2) * (n : ℝ) ≤ (w x : ℝ) := (Finset.mem_filter.mp hx).2
          linarith
        _ = (Slo.card : ℝ) * ((α / 2) * (n : ℝ)) := by rw [Finset.sum_const, nsmul_eq_mul]
    have hSlo_le_S : (Slo.card : ℝ) ≤ (S.card : ℝ) :=
      Nat.cast_le.mpr (Finset.card_le_card (Finset.filter_subset _ _))
    have hSlo_le_n2 : (Slo.card : ℝ) ≤ (n : ℝ) ^ 2 := hSlo_le_S.trans hS_le
    have h2 : (Slo.card : ℝ) * ((α / 2) * (n : ℝ)) ≤ (n : ℝ) ^ 2 * ((α / 2) * (n : ℝ)) :=
      mul_le_mul_of_nonneg_right hSlo_le_n2 (by positivity)
    have h3 : (n : ℝ) ^ 2 * ((α / 2) * (n : ℝ)) = (α / 2) * (n : ℝ) ^ 3 := by ring
    linarith
  have hmul : (n : ℝ) * ((α / 2) * (n : ℝ) ^ 2) ≤ (n : ℝ) * (Shi.card : ℝ) := by
    have heq : (n : ℝ) * ((α / 2) * (n : ℝ) ^ 2) = (α / 2) * (n : ℝ) ^ 3 := by ring
    linarith
  exact le_of_mul_le_mul_left hmul hn_pos

end Erdos101R20WeightedAvg

theorem OMA.solution : OMA.R_Erdos101_erdos_101_R20_H2_R1_H2_R1.H1 :=
  Erdos101R20WeightedAvg.main_proof

import OMAReductions.R_Erdos142_erdos_142_variants_lower_R31_H1_R2_H1_R1

/-!
# Proof of `Erdos142.erdos_142.variants.lower.R31.H1.R2.H1.R1.H2`: Dyadic telescoping harmonic mass bound

We prove `OMA.R_Erdos142_erdos_142_variants_lower_R31_H1_R2_H1_R1.H2`: given a finite set
`A : Finset ℕ`, a nonnegative potential `u : ℕ → ℝ`, and a dyadic cutoff `m : ℕ` with
`∀ a ∈ A, 2 ^ m ≤ a` and `∀ j ≥ m, |(A ∩ [2^j, 2^(j+1)))| / 2^j ≤ u j - u (j + 1)`, the
harmonic sum satisfies `∑ a ∈ A, (a : ℝ)⁻¹ ≤ u m`.

## Proof outline
1. Choose `M = max m (A.sup id + 1)` so `m ≤ M` and every `a ∈ A` satisfies `a < 2 ^ M`.
2. Partition `A` into the pairwise-disjoint dyadic blocks `A ∩ Ico (2 ^ j) (2 ^ (j + 1))` for
   `j ∈ Ico m M` (assigning each `a ∈ A` to `j = Nat.log 2 a`).
3. On block `j`, every element satisfies `2 ^ j ≤ a`, so `(a : ℝ)⁻¹ ≤ ((2 : ℝ) ^ j)⁻¹`, giving
   `∑ a ∈ A ∩ Ico (2 ^ j) (2 ^ (j + 1)), (a : ℝ)⁻¹ ≤ |(A ∩ Ico (2 ^ j) (2 ^ (j + 1)))| / 2 ^ j ≤ u j - u (j + 1)`.
4. Summing over `j ∈ Ico m M` telescopes to `u m - u M ≤ u m` since `0 ≤ u M`.
-/

namespace Erdos142DyadicTelescoping

open Finset
open scoped BigOperators

/-- Telescoping identity for `∑ j ∈ Ico m (m + k), (u j - u (j + 1))`. -/
lemma sum_Ico_sub_succ (u : ℕ → ℝ) (m k : ℕ) :
    ∑ j ∈ Finset.Ico m (m + k), (u j - u (j + 1)) = u m - u (m + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← Nat.add_assoc, Finset.sum_Ico_succ_top (Nat.le_add_right m k), ih]
    ring

/-- Main proof of `OMA.R_Erdos142_erdos_142_variants_lower_R31_H1_R2_H1_R1.H2`. -/
theorem main_proof : OMA.R_Erdos142_erdos_142_variants_lower_R31_H1_R2_H1_R1.H2 := by
  intro A u m hu_nn hA_lo hstep
  let M : ℕ := max m (A.sup id + 1)
  have hmM : m ≤ M := le_max_left _ _
  have hA_hi : ∀ a ∈ A, a < 2 ^ M := by
    intro a ha
    have hle_sup : a ≤ A.sup id := Finset.le_sup (f := id) ha
    have hlt_M : a < M := lt_of_le_of_lt hle_sup (lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _))
    exact lt_trans hlt_M Nat.lt_two_pow_self
  let blk : ℕ → Finset ℕ := fun j => A ∩ Finset.Ico (2 ^ j) (2 ^ (j + 1))
  have hdisj : (Finset.Ico m M : Set ℕ).PairwiseDisjoint blk := by
    intro j₁ _ j₂ _ hne
    refine Finset.disjoint_left.mpr fun a ha₁ ha₂ => ?_
    have h1 := Finset.mem_Ico.mp (Finset.mem_inter.mp ha₁).2
    have h2 := Finset.mem_Ico.mp (Finset.mem_inter.mp ha₂).2
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hpow : 2 ^ (j₁ + 1) ≤ 2 ^ j₂ := Nat.pow_le_pow_right (by decide) hlt
      omega
    · have hpow : 2 ^ (j₂ + 1) ≤ 2 ^ j₁ := Nat.pow_le_pow_right (by decide) hgt
      omega
  have hpart : A = (Finset.Ico m M).biUnion blk := by
    ext a
    simp only [blk, Finset.mem_biUnion, Finset.mem_Ico, Finset.mem_inter]
    constructor
    · intro ha
      have hlo : 2 ^ m ≤ a := hA_lo a ha
      have hhi : a < 2 ^ M := hA_hi a ha
      have ha_pos : 0 < a := lt_of_lt_of_le (Nat.pow_pos (by decide)) hlo
      let j : ℕ := Nat.log 2 a
      have hj_lo : 2 ^ j ≤ a := Nat.pow_log_le_self 2 ha_pos.ne'
      have hj_hi : a < 2 ^ (j + 1) := Nat.lt_pow_succ_log_self (by decide) a
      have hmj : m ≤ j := by
        by_contra hlt
        have h1 : j + 1 ≤ m := by omega
        have hpow : 2 ^ (j + 1) ≤ 2 ^ m := Nat.pow_le_pow_right (by decide) h1
        omega
      have hjM : j < M := by
        by_contra hge
        have h1 : M ≤ j := by omega
        have hpow : 2 ^ M ≤ 2 ^ j := Nat.pow_le_pow_right (by decide) h1
        omega
      exact ⟨j, ⟨hmj, hjM⟩, ha, hj_lo, hj_hi⟩
    · rintro ⟨_, _, ha, _⟩
      exact ha
  have hblk_le : ∀ j ∈ Finset.Ico m M,
      ∑ a ∈ blk j, (a : ℝ)⁻¹ ≤ u j - u (j + 1) := by
    intro j hj
    have hjm : m ≤ j := (Finset.mem_Ico.mp hj).1
    have hpow_pos : (0 : ℝ) < (2 : ℝ) ^ j := by positivity
    calc
      ∑ a ∈ blk j, (a : ℝ)⁻¹
          ≤ ∑ _a ∈ blk j, ((2 : ℝ) ^ j)⁻¹ := by
            refine Finset.sum_le_sum fun a ha => ?_
            have hle_nat : 2 ^ j ≤ a := (Finset.mem_Ico.mp (Finset.mem_inter.mp ha).2).1
            have hle_r : (2 : ℝ) ^ j ≤ (a : ℝ) := by exact_mod_cast hle_nat
            exact inv_anti₀ hpow_pos hle_r
      _ = ((blk j).card : ℝ) / (2 : ℝ) ^ j := by
            rw [Finset.sum_const, nsmul_eq_mul, div_eq_mul_inv]
      _ ≤ u j - u (j + 1) := hstep j hjm
  calc
    ∑ a ∈ A, (a : ℝ)⁻¹
        = ∑ a ∈ (Finset.Ico m M).biUnion blk, (a : ℝ)⁻¹ := by rw [← hpart]
    _ = ∑ j ∈ Finset.Ico m M, ∑ a ∈ blk j, (a : ℝ)⁻¹ := Finset.sum_biUnion hdisj
    _ ≤ ∑ j ∈ Finset.Ico m M, (u j - u (j + 1)) := Finset.sum_le_sum hblk_le
    _ = u m - u M := by
          have hsub : m + (M - m) = M := Nat.add_sub_of_le hmM
          conv_lhs => rw [← hsub]
          rw [sum_Ico_sub_succ u m (M - m), hsub]
    _ ≤ u m := by linarith [hu_nn M]

end Erdos142DyadicTelescoping

theorem OMA.solution : OMA.R_Erdos142_erdos_142_variants_lower_R31_H1_R2_H1_R1.H2 :=
  Erdos142DyadicTelescoping.main_proof

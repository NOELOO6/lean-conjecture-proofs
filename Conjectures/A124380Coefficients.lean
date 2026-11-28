import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Nat.Factorial.BigOperators
import Mathlib.Tactic.Positivity

/-! # Coefficients of the series in A124380 -/

namespace A124380
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

/-- The kth summand in the generating function. The factor indexed by zero is one. -/
def summand (k : ℕ) : ℕ⟦X⟧ := X^k * ∏ i ∈ range k, (1+C (i+1:ℕ)*X)

def a (n : ℕ) : ℕ := coeff n (∑ j ∈ range (n+1), summand j)

theorem original_summand (k : ℕ) :
    X^k * (∏ i ∈ range (k+1), (1+C i*X : ℕ⟦X⟧)) = summand k := by
  rw [prod_range_succ']
  simp [summand]

theorem stabilizes {n N : ℕ} (h : n+1≤N) :
    coeff n (∑ j ∈ range N,summand j) = a n := by
  induction N,h using Nat.le_induction with
  | base => rfl
  | succ N h ih =>
    rw [sum_range_succ,map_add,ih,summand,coeff_X_pow_mul']
    simp [show ¬N≤n by omega]

private def weight (s : Finset ℕ) := ∏ i ∈ s, (i+1)

private def contribution (n k : ℕ) := ∑ s ∈ (range k).powerset,
  if n=k+s.card then weight s else 0

private theorem expansion (n : ℕ) : a n = ∑ k ∈ range (n+1), contribution n k := by
  rw [a,map_sum]
  apply sum_congr rfl
  intro k hk
  rw [summand,prod_one_add,mul_sum,map_sum]
  apply sum_congr rfl
  intro s hs
  simp only [prod_mul_distrib,prod_const,← map_prod]
  change coeff n (X^k*(C (weight s)*X^s.card)) = _
  rw [show X^k*(C (weight s) * X^s.card) = C (weight s)*X^(k+s.card) by rw [pow_add]; ring,
    coeff_C_mul_X_pow]

/-- The middle factorial comes from choosing every one of the first floor(n/2) factors. -/
theorem bounds (n : ℕ) (hn : 1 ≤ n) :
    (n/2).factorial ≤ a n ∧ a n ≤ (n+1)*2^n*n^(n/2) := by
  rw [expansion]
  let k := n/2
  let j := n-k
  have hk : k≤j := by dsimp [j,k]; omega
  have hj : j≤n := Nat.sub_le _ _
  have hmem : range k ∈ (range j).powerset := mem_powerset.mpr (range_mono hk)
  have hjmem : j∈range (n+1) := by simp only [mem_range]; omega
  have hnj : n=j+k := by dsimp [j,k]; omega
  constructor
  · have hinner := Finset.single_le_sum (f := fun s : Finset ℕ =>
        if n=j+s.card then weight s else 0) (fun _ _ => Nat.zero_le _) hmem
    have houter := Finset.single_le_sum (f := contribution n) (fun _ _ => Nat.zero_le _) hjmem
    apply le_trans ?_ houter
    simpa only [contribution,weight,card_range,if_pos hnj,prod_range_add_one_eq_factorial] using hinner
  · calc
      _ ≤ ∑ _k ∈ range (n+1), 2^n*n^(n/2) := by
        apply sum_le_sum
        intro j hj
        have hjn : j≤n := by simpa using hj
        calc
          contribution n j ≤ ∑ _s ∈ (range j).powerset, n^(n/2) := by
            apply sum_le_sum
            intro s hs
            split_ifs with he
            · have hsub := mem_powerset.mp hs
              have hc : s.card≤j := by simpa using card_le_card hsub
              have hc' : s.card≤n/2 := by omega
              calc
                weight s ≤ ∏ _i ∈ s,n := by
                  apply prod_le_prod'
                  intro i hi
                  have := mem_range.mp (hsub hi)
                  omega
                _ = n^s.card := prod_const _
                _ ≤ _ := Nat.pow_le_pow_right hn hc'
            · exact Nat.zero_le _
          _ = 2^j*n^(n/2) := by simp
          _ ≤ _ := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hjn)
      _ = _ := by simp [mul_assoc]

#print axioms stabilizes
#print axioms bounds
end
end A124380

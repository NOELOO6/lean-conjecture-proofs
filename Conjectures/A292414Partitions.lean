import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Data.Nat.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Weighted distinct-part partitions in OEIS A292414 -/

namespace A292414
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

/-- The first N factors. The coefficient of degree n stabilizes when N reaches n. -/
def product (n N : ℕ) : ℕ⟦X⟧ :=
  ∏ i ∈ range N, (1+C (2^n : ℕ)*X^(i+1))

def a (n : ℕ) : ℕ := coeff n (product n n)

theorem stabilizes (n N : ℕ) (h : n ≤ N) : coeff n (product n N)=a n := by
  induction N,h using Nat.le_induction with
  | base => rfl
  | succ N h ih =>
    rw [product,prod_range_succ,mul_add,mul_one,map_add,← mul_assoc,coeff_mul_X_pow']
    simp only [if_neg (show ¬ N+1 ≤ n by omega),add_zero]
    exact ih

private def weight (s : Finset ℕ) := ∑ i ∈ s, (i+1)

private theorem expansion (n : ℕ) :
    a n = ∑ s ∈ (range n).powerset, if n=weight s then 2^(n*s.card) else 0 := by
  rw [a,product,prod_one_add,map_sum]
  apply sum_congr rfl
  intro s hs
  rw [prod_mul_distrib,prod_const,prod_pow_eq_pow_sum,← map_pow,coeff_C_mul_X_pow,
    ← pow_mul]
  rfl

private theorem min_weight (s : Finset ℕ) : s.card*(s.card+1) ≤ 2*weight s := by
  induction s using Finset.induction_on_max with
  | empty => simp [weight]
  | insert i s hi ih =>
    have hni : i∉s := fun h => Nat.lt_irrefl _ (hi i h)
    have hcard : s.card ≤ i := by
      have sub : s ⊆ range i := fun x hx => mem_range.mpr (hi x hx)
      simpa using card_le_card sub
    rw [card_insert_of_notMem hni]
    simp only [weight,sum_insert hni] at *
    nlinarith

private theorem weight_range (k : ℕ) : 2*weight (range k)=k*(k+1) := by
  induction k with
  | zero => simp [weight]
  | succ k ih =>
    simp only [weight,sum_range_succ] at *
    nlinarith

private theorem witness {n k : ℕ} (h : weight (range (k+1)) ≤ n) :
    ∃ s ∈ (range n).powerset, weight s=n ∧ s.card=k+1 := by
  have hle : weight (range k)+k+1 ≤ n := by
    simpa only [weight,sum_range_succ,add_assoc] using h
  let i := n-weight (range k)-1
  have hik : k ≤ i := by dsimp [i]; omega
  have hin : i<n := by dsimp [i]; omega
  have hi : i∉range k := by simpa using hik
  refine ⟨insert i (range k),mem_powerset.mpr ?_,?_,?_⟩
  · exact insert_subset (mem_range.mpr hin) (range_mono (by omega))
  · simp only [weight,sum_insert hi]
    change i+1+weight (range k)=n
    dsimp [i]; omega
  · simp [hi]

/-- The maximum possible number of distinct parts is within one of √(2n).
These two powers of two suffice to determine the logarithmic asymptotic. -/
theorem bounds (n : ℕ) (hn : 2 ≤ n) :
    2^(n*((2*n).sqrt-1)) ≤ a n ∧ a n ≤ 2^(n*((2*n).sqrt+1)) := by
  have hm : 2 ≤ (2*n).sqrt := Nat.le_sqrt.mpr (by omega)
  have hlo := Nat.sqrt_le' (2*n)
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hm
  rw [Nat.add_comm] at hk
  have hw := weight_range (k+1)
  have hl : weight (range (k+1)) ≤ n := by rw [hk] at hlo; nlinarith
  obtain ⟨s,hs,hw',hcard⟩ := witness hl
  rw [expansion]
  constructor
  · have hterm := Finset.single_le_sum (f := fun u : Finset ℕ =>
        if n=weight u then 2^(n*u.card) else 0) (fun _ _ => Nat.zero_le _) hs
    simpa only [hw',if_pos rfl,if_true,hcard,hk,show k+2-1=k+1 by omega] using hterm
  · calc
      _ ≤ ∑ _s ∈ (range n).powerset, 2^(n*(2*n).sqrt) := by
        apply sum_le_sum
        intro s hs
        split_ifs with he
        · have hmin := min_weight s
          rw [← he] at hmin
          have h : s.card ≤ (2*n).sqrt := Nat.le_sqrt.mpr (by nlinarith)
          exact Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_left _ h)
        · exact Nat.zero_le _
      _ = 2^(n*((2*n).sqrt+1)) := by
        simp only [sum_const,card_powerset,card_range,nsmul_eq_mul]
        change 2^n * 2^(n*(2*n).sqrt) = 2^(n*((2*n).sqrt+1))
        rw [← pow_add]
        congr 1
        ring

#print axioms stabilizes
#print axioms bounds
end
end A292414

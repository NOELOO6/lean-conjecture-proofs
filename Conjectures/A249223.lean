/-
The periods and partition interpretations of divisor-width columns

What is the least period of each column in Pol’s divisor-width array?

Column k of Pol’s width triangle counts divisors of n in (k/2,k] once the triangular row
is long enough to contain that column. Its least period is lcm(1,…,k). A multiple of
every divisor in the interval attains the maximum possible count. Any period must
preserve that maximum and must therefore be divisible by all of 1,…,k.

The fourth column counts the partitions in A337976 for every n ≥ 10. The smaller part is
n/3 or n/4 because the ratio q of the parts satisfies q−1 dividing 2. The fifth column
counts divisors in {3,4,5} for every n ≥ 15, answering Pol’s last comparison question.
The proof begins with consecutive positive parts and also checks the two period-six
patterns in the third column. Höft previously identified the divisor interval and
discussed the periods and the third and fourth columns.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A249223.md
-/

module

public import Conjectures.DivisorPartitionColumnFour

/-! # Pol's periodic-width column questions for the symmetric divisor diagram -/
@[expose] public section
namespace Conjectures.DivisorColumns
open Finset
open Conjectures.DivisorStaircase (tri)
noncomputable section

def threeToFive (n : ℕ) := ({3,4,5}:Finset ℕ).filter fun d => d∣n

theorem column_three (n : ℕ) (hn : 6≤n) : column n 3=ind n 2+ind n 3 := by
  rw [column_eq _ _ (by exact hn)];norm_num [tally,sum_range_succ];ring

theorem column_four (n : ℕ) (hn : 10≤n) : column n 4=((twoParts n).card:ℤ) := by
  rw [column_eq _ _ (by exact hn),partition_count n hn];norm_num [tally,sum_range_succ];ring

theorem column_five (n : ℕ) (hn : 15≤n) : column n 5=((threeToFive n).card:ℤ) := by
  rw [width_count _ _ (by exact hn)]
  congr 1
  have hu : upper 5={2,3,4} := by decide +kernel
  rw [hu]
  refine card_bij' (fun i _ => i+1) (fun d _ => d-1) ?_ ?_ ?_ ?_
  · intro i hi
    have h := mem_filter.mp hi
    apply mem_filter.mpr;refine ⟨?_,h.2⟩
    simp only [mem_insert,mem_singleton] at *;omega
  · intro d hd
    have h := mem_filter.mp hd
    simp only [mem_insert,mem_singleton] at h
    apply mem_filter.mpr
    constructor
    · simp only [mem_insert,mem_singleton];omega
    · rw [show d-1+1=d by omega];exact h.2
  · intro _ _;omega
  · intro d hd;have h := (mem_filter.mp hd).1;simp only [mem_insert,mem_singleton] at h;omega


theorem main :
    (∀ k p : ℕ,period k p ↔ cycle k∣p) ∧
    List.map cycle [1,2,3,4,5,6,7,8]=[1,2,6,12,60,60,420,840] ∧
    column 6 3=2 ∧ column 7 3=0 ∧
    (∀ n : ℕ,column (n+8) 3=([1,1,1,0,2,0]:List ℤ)[n%6]!) ∧
    (∀ n : ℕ,column (n+7) 3=([0,1,1,1,0,2]:List ℤ)[n%6]!) ∧
    (∀ n : ℕ,10≤n → column n 4=((twoParts n).card:ℤ)) ∧
    (∀ n : ℕ,15≤n → column n 5=((threeToFive n).card:ℤ)) := by
  refine ⟨period_iff,by decide +kernel,?_,?_,?_,?_,column_four,column_five⟩
  · rw [column_three _ (by decide)];decide +kernel
  · rw [column_three _ (by decide)];decide +kernel
  · intro n
    rw [column_three _ (by omega)]
    unfold ind
    have := Nat.mod_lt n (by decide : 0<6)
    generalize h : n%6=r at *
    interval_cases r <;> split_ifs <;> norm_num <;> omega
  · intro n
    rw [column_three _ (by omega)]
    unfold ind
    have := Nat.mod_lt n (by decide : 0<6)
    generalize h : n%6=r at *
    interval_cases r <;> split_ifs <;> norm_num <;> omega

end
end Conjectures.DivisorColumns
#print axioms Conjectures.DivisorColumns.main

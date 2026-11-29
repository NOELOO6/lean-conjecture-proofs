module

public import Conjectures.FibonacciEntryRanks
public import Mathlib.Data.Finset.Max

/-! # Initial divisors of a Fibonacci number and rankLCM least common multiples -/

@[expose] public section
namespace Conjectures.FibonacciRecords
open Finset
noncomputable section
open Classical

def rankLCM : ℕ → ℕ
  | 0 => 1
  | m+1 => (rankLCM m).lcm (entry (m+1))

def dividesUpTo (n m : ℕ) := ∀ i,0 < i → i≤m → i∣Nat.fib n
def feasible (n : ℕ) := (range (Nat.fib n+1)).filter (dividesUpTo n)
theorem feasible_zero (n : ℕ) : 0∈feasible n := by
  simp only [feasible,mem_filter,mem_range];exact ⟨by omega,fun i hi h => by omega⟩
def capacity (n : ℕ) := (feasible n).max' ⟨0,feasible_zero n⟩

theorem prefix_pos (m : ℕ) : 0<rankLCM m := by
  induction m with
  | zero => decide
  | succ m ih => exact Nat.lcm_pos ih (entry_spec (Nat.succ_pos _)).1

theorem prefix_mono : Monotone rankLCM := monotone_nat_of_le_succ fun m =>
  Nat.le_of_dvd (prefix_pos (m+1)) (Nat.dvd_lcm_left _ _)

theorem prefix_iff (n m : ℕ) : rankLCM m∣n ↔ dividesUpTo n m := by
  induction m with
  | zero => simp [rankLCM,dividesUpTo];omega
  | succ m ih =>
    rw [rankLCM,Nat.lcm_dvd_iff,ih,entry_dvd_iff (Nat.succ_pos _)]
    constructor
    · rintro ⟨h,d⟩ i hi le
      rcases Nat.lt_or_eq_of_le le with lt|rfl
      · exact h i hi (by omega)
      · exact d
    · intro h;exact ⟨fun i hi le => h i hi (by omega),h _ (Nat.succ_pos _) (le_refl _)⟩

theorem capacity_spec (n : ℕ) : dividesUpTo n (capacity n) :=
  (mem_filter.mp (max'_mem _ _)).2

theorem le_capacity {n : ℕ} (hn : 0<n) (m : ℕ) :
    m≤capacity n ↔ dividesUpTo n m := by
  constructor
  · intro le i hi lim;exact capacity_spec n i hi (lim.trans le)
  · intro all
    have small : m≤Nat.fib n := by
      by_cases h : m=0
      · omega
      · exact Nat.le_of_dvd (Nat.fib_pos.mpr hn) (all m (by omega) (le_refl _))
    exact le_max' _ _ (mem_filter.mpr ⟨mem_range.mpr (by omega),all⟩)

theorem prefix_capacity {n : ℕ} (hn : 0<n) (m : ℕ) :
    rankLCM m∣n ↔ m≤capacity n := (prefix_iff n m).trans (le_capacity hn m).symm

theorem capacity_pos {n : ℕ} (hn : 0<n) : 0<capacity n := by
  apply (le_capacity hn 1).mpr
  intro i hi lim
  rw [show i=1 by omega];exact one_dvd _

end
end Conjectures.FibonacciRecords

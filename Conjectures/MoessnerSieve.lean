module

public import Conjectures.MoessnerBlocks

/-! # The list sieve and its circled entries

An input block is a consecutive list of primes (or other input terms).
A pass deletes its last entry, then forms partial sums of all remaining
entries with the carry from the preceding block. Reading the final
entry before each pass gives one row, from right to left.
-/

@[expose] public section
namespace Conjectures.Moessner
open Finset

def passes (raw : List ℕ) (carry : ℕ → ℕ) : ℕ → List ℕ
  | 0 => raw
  | t+1 =>
    let kept := (passes raw carry t).dropLast
    (List.range kept.length).map fun j =>
      carry (t+1) + ∑ i∈range (j+1),kept[i]?.getD 0

def circled (s : ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n+1 =>
    let raw := (List.range (n+1)).map fun i => s (tri n+(i+1))
    let prev := circled s n
    (List.range (n+1)).map fun t =>
      let xs := passes raw (fun k => prev[k]?.getD 0) t
      xs[xs.length-1]?.getD 0

theorem passes_eq (input carry : ℕ → ℕ) (m t : ℕ) :
    passes ((List.range m).map fun i => input (i+1)) carry t =
      (List.range (m-t)).map fun i => cell input carry t (i+1) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [passes,ih]
    simp only [List.length_dropLast,List.length_map,List.length_range]
    rw [show m-t-1=m-(t+1) by omega]
    apply List.map_congr_left
    intro j hj
    have hj' := List.mem_range.mp hj
    simp only [cell,Nat.add_left_cancel_iff]
    apply sum_congr rfl
    intro i hi
    have hi' := mem_range.mp hi
    have ho : i<((List.range (m-t)).map fun i => cell input carry t (i+1)).dropLast.length := by simp; omega
    simp [List.getElem?_eq_getElem ho, List.getElem_dropLast]

private theorem block_out (s : ℕ → ℕ) {n t : ℕ} (h : n≤t) : block s n t=0 := by
  cases n with
  | zero => rfl
  | succ n => simp [block,show ¬t≤n by omega]

theorem circled_eq (s : ℕ → ℕ) (n : ℕ) :
    circled s n=(List.range n).map (block s n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [circled,ih]
    have carry : (fun k : ℕ => ((List.range n).map (block s n))[k]?.getD 0)=block s n := by
      funext k
      by_cases h : k<n
      · simp [h]
      · simp [h,block_out s (show n≤k by omega)]
    rw [carry]
    apply List.map_congr_left
    intro t ht
    have ht' := List.mem_range.mp ht
    rw [passes_eq (fun j => s (tri n+j))]
    simp [show n+1-t-1<n+1-t by omega,block,show t≤n by omega,
      show n+1-t-1+1=n+1-t by omega]

theorem circled_sum (s : ℕ → ℕ) (n : ℕ) : (circled s n).sum=rowSum s n := by
  rw [circled_eq,rowSum]
  generalize block s n=f
  induction n with
  | zero => rfl
  | succ n ih => simp [List.range_succ,List.map_append,ih,sum_range_succ]

end Conjectures.Moessner

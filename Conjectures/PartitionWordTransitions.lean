module

public import Conjectures.OrderedPartitionWords
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Tactic.Ring

/-! # The three states of an admissible prefix -/

@[expose] public section
namespace Conjectures.OrderedPartition
open Finset
noncomputable section

inductive Status | small | big | gap deriving DecidableEq
open Status

def status (w : List ℕ) : Status :=
  if high w=0 then small else if high w-1∈w then big else gap

def letters (w : List ℕ) : Finset ℕ :=
  match status w with
  | small => {0,1,2}
  | big => {high w-1,high w,high w+1,high w+2}
  | gap => {high w-1,high w}

theorem legal {w : List ℕ} (hw : w≠[]) (ha : admissible w) (x : ℕ) :
    x∈letters w ↔ admissible (x::w) := by
  rw [admissible_cons hw,and_iff_right ha,full_iff hw ha]
  unfold letters status
  split_ifs with h₀ h
  all_goals simp_all only [Finset.mem_insert,Finset.mem_singleton]
  all_goals simp; constructor <;> intro hx <;> omega

theorem status_eq_full {w : List ℕ} (hw : w≠[]) (ha : admissible w) :
    full w ↔ status w≠gap := by
  rw [full_iff hw ha]
  unfold status
  split_ifs <;> simp_all

theorem status_same (w : List ℕ) : status (high w::w)=status w := by
  by_cases h : high w=0
  · simp [status,high,h]
  · have h' : high w-1≠high w := by omega
    simp [status,high,h,h']

theorem status_prev (w : List ℕ) (hm : high w≠0) : status ((high w-1)::w)=big := by
  simp [status,high,hm]

theorem status_up (w : List ℕ) (hw : w≠[]) : status ((high w+1)::w)=big := by
  simp [status,high,high_mem hw]

theorem status_jump (w : List ℕ) : status ((high w+2)::w)=gap := by
  have h : high w+1∉w := by intro hi; have := le_high hi; omega
  simp [status,high,h]

def weight (a b c : ℕ) : Status → ℕ
  | small => a
  | big => b
  | gap => c

theorem weight_step (w : List ℕ) (hw : w≠[]) (a b c : ℕ) :
    ∑ x ∈ letters w, weight a b c (status (x::w)) =
      weight (a+b+c) (3*b+c) (b+c) (status w) := by
  by_cases hm : high w=0
  · have hs : status w=small := by simp [status,hm]
    have h₀ := status_same w
    have h₁ := status_up w hw
    have h₂ := status_jump w
    simp only [hm,zero_add,hs] at h₀ h₁ h₂
    simp [letters,hs,h₀,h₁,h₂,weight,add_assoc]
  · have lt : high w-1<high w := by omega
    have ne₁ : high w-1≠high w+1 := by omega
    have ne₂ : high w-1≠high w+2 := by omega
    by_cases hf : high w-1∈w
    · have hs : status w=big := by simp [status,hm,hf]
      simp [letters,hs,lt.ne,ne₁,ne₂,status_same,status_prev w hm,status_up w hw,
        status_jump,weight]
      omega
    · have hs : status w=gap := by simp [status,hm,hf]
      simp [letters,hs,lt.ne,status_same,status_prev w hm,weight]

end
end Conjectures.OrderedPartition

module

public import Conjectures.A233283
public import Mathlib.Algebra.GCDMonoid.Finset

/-! # The OEIS definitions as finite least common multiples and maxima -/

@[expose] public section
namespace Conjectures.FibonacciRecords
open Finset
noncomputable section
open Classical

def sourceRank (m : ℕ) := sInf {n : ℕ | 0<n ∧ m∣Nat.fib n}
def sourceLCM (m : ℕ) := (range m).lcm (fun j => sourceRank (j+1))
def sourceDepth (n : ℕ) :=
  ((range (Nat.fib n+1)).filter (fun m => ∀ i : ℕ,0 < i → i≤m → i∣Nat.fib n)).sup id

theorem sourceRank_eq {m : ℕ} (hm : 0<m) : sourceRank m=entry m := by
  have s : {n : ℕ | 0<n ∧ m∣Nat.fib n}.Nonempty := entry_exists hm
  have h:=Nat.sInf_mem s
  exact le_antisymm (Nat.sInf_le (entry_spec hm)) (entry_le hm h.1 h.2)

theorem sourceLCM_eq (m : ℕ) : sourceLCM m=rankLCM m := by
  induction m with
  | zero => simp [sourceLCM,rankLCM]
  | succ m ih =>
    rw [sourceLCM,range_add_one,lcm_insert,sourceRank_eq (Nat.succ_pos _)]
    change Nat.lcm (entry (m+1)) (sourceLCM m)=_
    rw [ih,rankLCM,Nat.lcm_comm]

theorem sourceDepth_eq (n : ℕ) : sourceDepth n=capacity n := by
  change (feasible n).sup id=(feasible n).max' _
  apply le_antisymm
  · exact Finset.sup_le fun x hx => le_max' _ x hx
  · exact le_sup (f:=id) (max'_mem _ _)

theorem record_formulas : (∀ n,(∃ j,recordAt sourceLCM j ∧ sourceLCM j=n) ↔ recordAt sourceDepth n) ∧
    ∀ B,∃ n,B<n ∧ recordAt sourceDepth n := by
  simpa only [show sourceLCM=rankLCM from funext sourceLCM_eq,
    show sourceDepth=capacity from funext sourceDepth_eq] using karttunen

end
end Conjectures.FibonacciRecords

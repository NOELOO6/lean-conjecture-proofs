module

public import Conjectures.KurkovSignedActions

/-! # Forward and backward shifts of restricted binary partition counts -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

/-- Partitions of 2^j t into powers of two at most 2^j. Removing the
largest parts leaves an amount 2^j·2s at the preceding cutoff. -/
def part : ℕ → ℕ → ℚ
  | 0,_ => 1
  | j+1,t => ∑ s∈range (t+1),part j (2*s)

theorem part_zero (j : ℕ) : part j 0=1 := by induction j <;> simp [part, *]

def unitColumn (j : ℕ) : ℚ := if j=0 then 1 else 0

theorem act_unit (b : Bool) (j : ℕ) : act b j unitColumn=signed b j 0 := by
  unfold act unitColumn
  simp [mul_ite,matrix_zero]

theorem act_part_step (b : Bool) (j t : ℕ) : act b (j+1) (fun i => part i t)=
    signed b (j+1) 0+∑ s∈range (t+1),
      act b j (fun i => act b i (fun r => part r (2*s))) := by
  rw [act_square]
  simp only [part,mul_one]
  simp_rw [act_sum]

theorem positive_shift (j t : ℕ) : act true j (fun r => part r t)=part j (t+1) := by
  induction j using Nat.strong_induction_on generalizing t with
  | h j ih =>
    cases j with
    | zero => simp [act,signed,matrix_zero,part]
    | succ j =>
      rw [act_part_step,part,sum_range_succ' (n:=t+1)]
      simp only [signed,↓reduceIte,mul_zero,part_zero,add_comm 1]
      rw [add_comm 1]
      congr 1
      apply sum_congr rfl
      intro s _
      rw [act_congr true j (g:=fun i => part i (2*s+1)) (fun i hi => ih i (by omega) _),ih j (by omega)]
      congr 1 <;> omega

theorem negative_shifts (j : ℕ) :
    act false j (fun r => part r 0)=unitColumn j ∧
    ∀ t,act false j (fun r => part r (t+1))=part j t := by
  induction j using Nat.strong_induction_on with
  | h j ih =>
    cases j with
    | zero => simp [act,signed,matrix_zero,part,unitColumn]
    | succ j =>
      have h0 : act false j (fun i => act false i (fun r => part r 0))=signed false j 0 := by
        rw [act_congr false j (g:=unitColumn) (fun i hi => (ih i (by omega)).1),act_unit]
      have stop : signed false (j+1) 0+signed false j 0=0 := by simp [signed,pow_succ]
      constructor
      · rw [act_part_step]
        simpa [h0,unitColumn] using stop
      · intro t
        rw [act_part_step,sum_range_succ' (n:=t+1)]
        simp only [mul_zero,h0]
        rw [←add_assoc] <;> try skip
        have eq (s : ℕ) : act false j (fun i => act false i (fun r => part r (2*(s+1))))=
            part j (2*s) := by
          rw [show 2*(s+1)=2*s+1+1 by omega,act_congr false j (g:=fun i => part i (2*s+1))
            (fun i hi => (ih i (by omega)).2 _),(ih j (by omega)).2]
        simp_rw [eq]
        rw [part]
        linarith

end Conjectures.KurkovPartitions

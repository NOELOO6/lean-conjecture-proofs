import Mathlib.Tactic

/-! # Hanna's signed triangle and Baril's dotted permutation pattern

The first column of A101897 is A101900. The recurrence is the one printed for
A101897. A permutation is indexed by rank, with p(a) the position of rank a.
A decreasing pair is allowed when it is contained in a 231 occurrence.
-/
namespace Conjectures.DottedEmbedding
open Finset
noncomputable section

def triangle : ℕ → ℕ → ℤ
  | 0,k => if k=0 then 1 else 0
  | n+1,0 => -∑ j : Fin (n+1), triangle (n+1) (j.val+1)
  | n+1,k+1 => if k ≤ n then ∑ j : Fin (n-k+1), triangle (n-k) j * triangle (j.val+k) k else 0
termination_by n k => 2*n + (if k=0 then 1 else 0)
decreasing_by all_goals simp_wf <;> split_ifs <;> omega

def Avoiding {n : ℕ} (p : Equiv.Perm (Fin n)) : Prop :=
  ∀ a b : Fin n, p a < p b → b < a →
    (∃ z : Fin n, b < z ∧ z < a ∧ p z < p a) ∨
    (∃ z : Fin n, a < z ∧ p a < p z ∧ p z < p b)

end
end Conjectures.DottedEmbedding

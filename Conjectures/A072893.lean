import Mathlib.Tactic

/-! Two finite obstructions for the parity recurrence as printed in OEIS A072893. -/
namespace Conjectures.A072893

def step (s : ℤ × ℤ) : ℤ × ℤ :=
  (s.2, if (s.1-s.2)%2=0 then (s.1+s.2)/2 else s.2-s.1)

def orbit (x : ℤ) (n : ℕ) := step^[n] (1,x)

def settles (x : ℤ) : Prop := ∃ N : ℕ, ∀ n ≥ N, (orbit x n).1 = 1

theorem fixed_after {x : ℤ} {k : ℕ} (h : orbit x k = (1,1)) : settles x := by
  refine ⟨k,?_⟩
  intro n hn
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hn
  unfold orbit at *
  rw [Nat.add_comm,Function.iterate_add_apply,h]
  exact congrArg Prod.fst (Function.iterate_fixed (show step (1,1)=(1,1) by decide) d)

theorem period_three (k : ℕ) : orbit 3 (6*k) = (1,3) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    unfold orbit at *
    rw [Nat.mul_succ,Nat.add_comm,Function.iterate_add_apply,ih]
    decide

theorem minus_three_recurs (k : ℕ) : (orbit 3 (6*k+4)).1 = -3 := by
  unfold orbit
  rw [Nat.add_comm,Function.iterate_add_apply]
  change (step^[4] (orbit 3 (6*k))).1 = _
  rw [period_three]
  decide

theorem three_fails_classification :
    ¬ settles 3 ∧ ¬ ∃ N : ℕ, ∀ n ≥ N, (orbit 3 n).1 ∈ ([(-1),3,1,2,0] : List ℤ) := by
  constructor
  · rintro ⟨N,h⟩
    have a := h (6*N+4) (by omega)
    rw [minus_three_recurs] at a
    norm_num at a
  · rintro ⟨N,h⟩
    have a := h (6*N+4) (by omega)
    rw [minus_three_recurs] at a
    exact (by decide : ¬ ((-3 : ℤ) ∈ [(-1),3,1,2,0])) a

theorem adjacent_gap :
    settles 8 ∧ settles 9 ∧ settles 1 ∧ settles 2 ∧ settles 6 ∧
    ¬ (9-8 : ℕ) ∈ [2,3,5,7,8,10] := by
  refine ⟨fixed_after (k:=30) ?_, fixed_after (k:=30) ?_, fixed_after (k:=0) ?_,
    fixed_after (k:=30) ?_, fixed_after (k:=30) ?_, ?_⟩ <;> decide

#print axioms three_fails_classification
#print axioms adjacent_gap
end Conjectures.A072893

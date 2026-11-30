import Conjectures.DeltaModel

namespace Conjectures.ExcedanceDelta
open Polynomial Finset
noncomputable section

/-- Weight of a rise terminating at height h. The zero value handles the lower boundary. -/
def rise (p q : ℝ) (h : ℕ) : ℝ :=
  let j : ℝ := (h/2 : ℕ)
  if h%2=0 then j*(p+q+(j-1)*p*q) else (1+j*p)*(1+j*q)

lemma rise_even (p q : ℝ) (j : ℕ) : rise p q (2*j) =
    (j:ℝ)*(p+q+((j:ℝ)-1)*p*q) := by simp [rise]
lemma rise_odd (p q : ℝ) (j : ℕ) : rise p q (2*j+1) =
    (1+(j:ℝ)*p)*(1+(j:ℝ)*q) := by simp [rise, show (2*j+1)/2=j by omega]
@[simp] lemma rise_zero (p q : ℝ) : rise p q 0 = 0 := by simp [rise]
@[simp] lemma rise_one (p q : ℝ) : rise p q 1 = 1 := by simp [rise]

lemma rise_swap (p q : ℝ) (h : ℕ) : rise p q h = rise q p h := by
  simp only [rise]
  split_ifs <;> ring

/-- Weighted nonnegative walks of t unit steps from h to zero. -/
def paths (p q : ℝ) : ℕ → ℕ → ℝ
  | 0, h => if h=0 then 1 else 0
  | t+1, 0 => rise p q 1 * paths p q t 1
  | t+1, h+1 => paths p q t h + rise p q (h+2)*paths p q t (h+2)

lemma paths_swap (p q : ℝ) (t h : ℕ) : paths p q t h = paths q p t h := by
  induction t generalizing h with
  | zero => rfl
  | succ t ih => cases h <;> simp only [paths, rise_swap p q, ih]

lemma paths_short (p q : ℝ) (t h : ℕ) (ht : t<h) : paths p q t h = 0 := by
  induction t generalizing h with
  | zero => simp [paths, show h≠0 by omega]
  | succ t ih =>
    cases h with
    | zero => omega
    | succ h => simp [paths, ih h (by omega), ih (h+2) (by omega)]

lemma paths_down (p q : ℝ) (h : ℕ) : paths p q h h = 1 := by
  induction h with
  | zero => rfl
  | succ h ih => simp [paths, ih, paths_short p q h (h+2) (by omega)]

/-- The DELTA recursion groups walks by the height of their first rise. -/
theorem first_rise (p q : ℝ) (n h : ℕ) :
    paths p q (2*(n+1)+h) h =
      ∑ j ∈ range (h+1), rise p q (j+1)*paths p q (2*n+(j+1)) (j+1) := by
  induction h with
  | zero =>
    simp only [Nat.add_zero, Nat.zero_add, sum_range_one]
    rw [show 2*(n+1) = (2*n+1)+1 by omega, paths]
  | succ h ih =>
    rw [show 2*(n+1)+(h+1) = (2*(n+1)+h)+1 by omega, paths, ih,
      sum_range_succ (n:=h+1), show 2*(n+1)+h=2*n+(h+2) by omega]

lemma rise_two (q : ℝ) (j : ℕ) :
    rise 2 q (j+1) = ((j:ℝ)+1)*(1+(j:ℝ)*q/2) := by
  obtain ⟨k,rfl|rfl⟩ : ∃ k, j=2*k ∨ j=2*k+1 :=
    ⟨j/2,by omega⟩
  · rw [rise_odd]; push_cast; ring
  · rw [show 2*k+1+1=2*(k+1) by omega,rise_even]; push_cast; ring

lemma eval_weight (q : ℝ) (j : ℕ) : (weight j).eval (q-1) = rise 2 q (j+1) := by
  simp [weight,rise_two];ring

theorem delta_eval (q : ℝ) (n h : ℕ) : (row n h).eval (q-1) = paths 2 q (2*n+h) h := by
  induction n generalizing h with
  | zero => simp [row, paths_down]
  | succ n ih => simp only [row, eval_finset_sum, eval_mul, eval_weight, ih, first_rise]

end
end Conjectures.ExcedanceDelta

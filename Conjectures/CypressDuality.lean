import Conjectures.CypressOperators

namespace Conjectures.KurkovCypress

open Finset

lemma process_zero (w : List Bool) : process w (fun _ => 0) = fun _ => 0 := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b
    · exact ih
    · have hz : partialSum (fun _ => 0) = fun _ => 0 := by funext x; simp [partialSum]
      simpa only [process, hz] using ih

lemma process_sum (w : List Bool) {ι : Type*} (s : Finset ι) (f : ι → ℕ → ℚ) :
    process w (fun x => ∑ i ∈ s, f i x) = fun x => ∑ i ∈ s, process w (f i) x := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using process_zero w
  | insert i s hi ih => simp only [Finset.sum_insert hi]; rw [process_add, ih]

lemma H_symm (a x : ℕ) : H a x = H x a := by
  unfold H
  rw [Nat.add_comm x a]
  congr 1
  simpa using (Nat.choose_symm (n := a+x) (k := x) (by omega))

lemma H_shift_sum (a x : ℕ) : H a (x+1) = ∑ i ∈ range (a+1), H i x := by
  rw [H_symm, ←partial_H, partialSum]
  apply Finset.sum_congr rfl
  intro i _
  exact H_symm _ _

/-- Reversing a word and interchanging zero with one transposes its binomial kernel. -/
theorem transpose (w : List Bool) (a x : ℕ) :
    process (w.map (!·)).reverse (H a) x = process w (H x) a := by
  induction w generalizing a x with
  | nil => exact H_symm a x
  | cons b w ih =>
    cases b
    · simp only [List.map_cons, Bool.not_false, List.reverse_cons, process_append, process]
      change (∑ j ∈ range (x+1), process (w.map (!·)).reverse (H a) j) =
        process w (fun z => H x (z+1)) a
      simp only [ih, H_shift_sum, process_sum]
    · simp only [List.map_cons, Bool.not_true, List.reverse_cons, process_append, process,
        partial_H]
      exact ih a (x+1)

def back (w : List Bool) := process w.reverse (fun _ => 1)

@[simp] lemma back_nil (x : ℕ) : back [] x = 1 := rfl

lemma back_one (w : List Bool) : back (true::w) = partialSum (back w) := by
  simp [back, List.reverse_cons, process_append, process]
lemma back_zero (w : List Bool) : back (false::w) = fun x => back w (x+1) := by
  simp [back, List.reverse_cons, process_append, process]

lemma back_diff (w : List Bool) (x : ℕ) :
    back w (x+1) = back w x + (if true ∈ w then back (clearFirst w) x else 0) := by
  induction w generalizing x with
  | nil => simp
  | cons b w ih =>
    cases b
    · simpa only [List.mem_cons, (show (true = false) = False by decide), false_or, back_zero, clearFirst] using ih (x+1)
    · simp [back_one, clearFirst, back_zero, partialSum, sum_range_succ (n:=x+1)]

lemma clear_length (w : List Bool) : (clearFirst w).length = w.length := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp [clearFirst, ih]

theorem aBits_correct (d : ℕ) (w : List Bool) (hw : w.length ≤ d) :
    (aBits d w : ℚ) = back w 0 := by
  induction d generalizing w with
  | zero => have : w = [] := List.length_eq_zero_iff.mp (by omega); subst w; rfl
  | succ d ih =>
    cases w with
    | nil => rfl
    | cons b w =>
      have hw' : w.length ≤ d := by simpa using hw
      cases b
      · rw [aBits, Nat.cast_add, ih w hw', back_zero]
        change _ = back w (0+1)
        rw [back_diff w 0]
        split_ifs with h
        · rw [ih _ (by simpa [clear_length] using hw')]
        · simp
      · rw [aBits, ih w hw', back_one]
        simp [partialSum]

lemma process_initial_ones (m : ℕ) : process (List.replicate m true) (fun _=>1) = H m := by
  induction m with
  | zero => exact H_zero.symm
  | succ m ih =>
    rw [List.replicate_succ', process_append, ih]
    exact partial_H m

/-- The low-first encoding from the question is the transpose of a row evaluation. -/
theorem encoded_value (w : List Bool) (m : ℕ) :
    let z := w.map (!·) ++ [false] ++ List.replicate m true
    (aBits z.length z : ℚ) = process (w++[true]) (fun _=>1) m := by
  dsimp only
  rw [aBits_correct _ _ (by rfl), back]
  simp only [List.reverse_append, List.reverse_replicate, List.reverse_cons, List.reverse_nil,
    List.nil_append, ←List.append_assoc, process_append, process_initial_ones, process]
  change process (w.map (!·)).reverse (fun x => H m (x+1)) 0 =
    ∑ i ∈ range (m+1), process w (fun _=>1) i
  simp only [H_shift_sum, process_sum, transpose, H_zero]

end Conjectures.KurkovCypress

import Conjectures.CypressModel

/-! The prefix-sum and shift lemmas are adapted from the catalogue proof of A358631. -/

namespace Conjectures.KurkovCypress
open Finset

def partialSum (f : ℕ → ℚ) (x : ℕ) := ∑ j∈range (x+1), f j
def process : List Bool → (ℕ → ℚ) → ℕ → ℚ
  | [], f => f
  | true::v, f => process v (partialSum f)
  | false::v, f => process v (fun x => f (x+1))

lemma process_append (u v : List Bool) (f : ℕ → ℚ) : process (u++v) f = process v (process u f) := by
  induction u generalizing f with
  | nil => rfl
  | cons b u ih => cases b <;> simp [process, ih]

lemma process_add (w : List Bool) (f h : ℕ → ℚ) :
    process w (fun x => f x+h x) = fun x => process w f x+process w h x := by
  induction w generalizing f h with
  | nil => rfl
  | cons b w ih =>
    cases b
    · exact ih _ _
    · simp only [process]
      rw [show partialSum (fun x => f x+h x) = fun x => partialSum f x+partialSum h x by
        funext x;simp [partialSum, Finset.sum_add_distrib]]
      exact ih _ _

lemma process_scale (w : List Bool) (c : ℚ) (f : ℕ → ℚ) :
    process w (fun x => c*f x) = fun x => c*process w f x := by
  induction w generalizing f with
  | nil => rfl
  | cons b w ih =>
    cases b
    · exact ih _
    · simp only [process]
      rw [show partialSum (fun x => c*f x) = fun x => c*partialSum f x by
        funext x;simp [partialSum, Finset.mul_sum]]
      exact ih _

lemma process_zeros (r : ℕ) (f : ℕ → ℚ) :
    process (List.replicate r false) f = fun x => f (x+r) := by
  induction r generalizing f with
  | zero => simp [process]
  | succ r ih => rw [List.replicate_succ, process, ih];simp [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

/-- Two binomial polynomials related by shifting and taking partial sums. -/
def H (a x : ℕ) : ℚ := (x+a).choose a
def J (a x : ℕ) : ℚ := (x+a).choose (a+1)

lemma partial_H (a : ℕ) : partialSum (H a) = H (a+1) := by
  funext x;induction x with
  | zero => simp [H, partialSum]
  | succ x ih =>
    change (∑ j∈range (x+1+1), H a j) = _
    rw [Finset.sum_range_succ, show (∑ j∈range (x+1), H a j) = H (a+1) x from ih]
    simp only [H, show x+1+(a+1) = (x+(a+1))+1 by omega, Nat.choose_succ_succ, Nat.cast_add]
    simp only [show x+1+a = x+(a+1) by omega];ring

lemma partial_J (a : ℕ) : partialSum (J a) = J (a+1) := by
  funext x;induction x with
  | zero => simp [J, partialSum]
  | succ x ih =>
    change (∑ j∈range (x+1+1), J a j) = _
    rw [Finset.sum_range_succ, show (∑ j∈range (x+1), J a j) = J (a+1) x from ih]
    simp only [J, show x+1+(a+1) = (x+(a+1))+1 by omega, Nat.choose_succ_succ, Nat.cast_add]
    simp only [show x+1+a = x+(a+1) by omega];ring

lemma shifted_J (a : ℕ) : (fun x => J a (x+1)) = H (a+1) := by
  funext x;unfold J H;rw [show x+1+a = x+(a+1) by omega]

lemma fill_process (w : List Bool) (hw : false∈w) (a : ℕ) :
    process w (J a) = process (fillRun w) (H a) := by
  induction w generalizing a with
  | nil => simp at hw
  | cons b w ih =>
    cases b
    · simp [process, fillRun, shifted_J, partial_H]
    · simp only [process, fillRun, partial_J, partial_H];apply ih;simp_all

lemma ones_process (w : List Bool) (hw : false∉w) (a : ℕ) :
    process w (J a) = J (a+w.length) ∧ process w (H a) = H (a+w.length) := by
  induction w generalizing a with
  | nil => simp [process]
  | cons b w ih =>
    cases b
    · simp at hw
    · simp only [process, partial_J, partial_H, List.length_cons]
      simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using ih (by simpa using hw) (a+1)

lemma H_zero : H 0 = fun _ => 1 := by funext x;simp [H]
lemma J_zero : J 0 = fun x : ℕ => (x:ℚ) := by funext x;simp [J]

lemma J_ratio (a x : ℕ) : (a+1:ℚ)*J a x = x*H a x := by
  have h := Nat.choose_succ_right_eq (x+a) a
  unfold J H
  push_cast [show x+a-a = x by omega] at *
  rw [mul_comm, mul_comm (x:ℚ)];exact_mod_cast h


end Conjectures.KurkovCypress

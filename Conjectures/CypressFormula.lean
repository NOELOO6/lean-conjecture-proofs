import Conjectures.CypressDuality
import Conjectures.CypressRows

namespace Conjectures.KurkovCypress

open Finset Polynomial

lemma value_nil (x : ℕ) : wordValue [] x = (x:ℚ)+1 := by
  simp [wordValue, process, partialSum]

lemma row_nil (d : ℕ) : row d [] = 1 + X := by cases d <;> rfl

lemma backwards_base (x : ℕ) : backwards 1 (1+X) (x:ℚ) =
    (Nat.factorial 1:ℚ) * wordValue [] x := by
  simp [backwards, value_nil, coeff_one, coeff_X]; ring

lemma value_zero_cons (w : List Bool) (x : ℕ) :
    wordValue (false::w) x = wordValue w x := rfl

/-- A value of the reversed row polynomial is a factorial times an iterated prefix sum. -/
theorem row_value (d : ℕ) (w : List Bool) (hw : w.length ≤ d) (x : ℕ) :
    backwards (w.count true+1) (row d w) (x:ℚ) =
      ((w.count true+1).factorial:ℚ) * wordValue w x := by
  induction d generalizing w with
  | zero =>
    have : w = [] := List.length_eq_zero_iff.mp (by omega)
    subst w
    simpa only [row_nil, List.count_nil, Nat.zero_add] using backwards_base x
  | succ d ih =>
    cases w with
    | nil => simpa only [row_nil, List.count_nil, Nat.zero_add] using backwards_base x
    | cons b v =>
      have hv : v.length ≤ d := by simpa using hw
      cases b
      · simpa [row, value_zero_cons, List.count_cons] using ih v hv
      · obtain ⟨g,u,rfl,hu⟩ := normal_split v
        let v := List.replicate g false ++ u
        let r := u.count true
        have hc : v.count true = r := by simp [v, r, List.count_replicate]
        have hcp : (v.takeWhile (!·)).length = g := prefix_length g u hu
        have hfill : fill v = List.replicate g false ++ fillRun u := fill_prefix g u hu
        have hh := ih v hv
        rw [hc, value_zeros] at hh
        simp only [List.count_cons_self, row]
        change backwards (v.count true+1+1) (C ((v.count true+2)*((v.takeWhile (!·)).length+1)) *
          X * row d v + row d (fill v)) (x:ℚ) = ((v.count true+1+1).factorial:ℚ) * _
        rw [hc, hcp, backwards_add, backwards_cxp, hh, value_step]
        have hi := ih (fill v) (by rw [fill_length]; exact hv)
        by_cases h : false ∈ u
        · have hf : (fill v).count true = r+1 := by
            simp [hfill, r, List.count_replicate, fillRun_count u h]
          rw [hf, hfill, value_zeros] at hi
          rw [hfill, hi, value_filled u h x, Nat.factorial_succ (r+1)]
          push_cast
          ring
        · have hs : fill v = v := by rw [hfill, fillRun_same u h]
          rw [hs, backwards, row_coeff_high d v hv (r+1+1) (by omega), Nat.cast_zero, zero_add,
            hh, Nat.factorial_succ (r+1)]
          have hr := value_unfilled u h x
          change ((r:ℚ)+2)*_ = _ at hr
          push_cast
          linear_combination -((r+1).factorial:ℚ) * hr

theorem backwards_sum (d : ℕ) (p : Polynomial ℕ) (x : ℚ) :
    backwards d p x = ∑ i ∈ range (d+1), x^i * (p.coeff (d-i):ℚ) := by
  induction d with
  | zero => simp [backwards]
  | succ d ih =>
    rw [backwards, ih, Finset.mul_sum, sum_range_succ' (n:=d+1)]
    simp only [Nat.succ_sub_succ_eq_sub, pow_succ, pow_zero, one_mul, Nat.sub_zero]
    rw [add_comm]
    congr 1
    apply Finset.sum_congr rfl
    intro i hi
    ring

theorem polynomial_formula (w : List Bool) (m : ℕ) :
    let z := w.map (!·) ++ [false] ++ List.replicate (m+1) true
    let r := w.count true
    (aBits z.length z : ℚ) = (1 / (Nat.factorial (r+1):ℚ)) *
      (∑ k ∈ Icc 1 (r+2), ((m+1:ℕ):ℚ)^(k-1) *
        ((row w.length w).coeff (r+2-k):ℚ)) := by
  dsimp only
  rw [encoded_value]
  change wordValue w (m+1) = _
  have hv := row_value w.length w (le_refl _) (m+1)
  rw [backwards_sum] at hv
  rw [←Finset.Ico_succ_right_eq_Icc, sum_Ico_eq_sum_range]
  simp only [Nat.add_sub_cancel, Nat.succ_sub_one, Nat.add_sub_add_right, Nat.one_add,
    Nat.succ_sub_succ_eq_sub] at *
  have hn : ((w.count true+1).factorial:ℚ) ≠ 0 := by positivity
  field_simp
  first | exact hv.symm | simpa [mul_comm, Nat.add_assoc] using hv.symm

end Conjectures.KurkovCypress

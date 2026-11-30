import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic

/-! A comparison criterion for the ratio of the ordinary and strict
partition numbers in A330996. -/

namespace PartitionRatio
open Finset

theorem small_ratios (q : ℕ → ℚ) (positive : ∀ n, 0 < q n)
    (logc : ∀ n ≥ 33, q (n-1)*q (n+1) ≤ (q n)^2) :
    ∀ m ≥ 32, ∀ n ≥ m, q (n+1)/q n ≤ q (m+1)/q m := by
  intro m hm n hn
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ n hn ih =>
    apply le_trans _ ih
    rw [div_le_div_iff₀ (positive _) (positive _)]
    have h := logc (n+1) (by omega)
    simp only [Nat.add_sub_cancel] at h
    nlinarith

/-- Every potentially negative term in the partition convolution has a
small index. Pair these terms explicitly using the doubling bound for p. -/
theorem compare (p q : ℕ → ℚ) (hp : ∀ n, 0 ≤ p n) (hq : ∀ n, 0 < q n)
    (doubling : ∀ j, p (j+1) ≤ 2*p j)
    (conv : ∀ n, p n = ∑ j ∈ range (n/2+1), p j*q (n-2*j))
    (logc : ∀ n ≥ 33, q (n-1)*q (n+1) ≤ (q n)^2)
    (grows : ∀ n, q n ≤ q (n+1))
    (endpoints : 11*q 92 ≤ 12*q 91)
    (initial : ∀ m, 2 ≤ m → m ≤ 32 → m ≠ 3 → 12*q m ≤ 11*q (m+1))
    (head : q 0=1 ∧ q 1=1 ∧ q 2=1 ∧ q 3=2 ∧ q 4=2 ∧ q 5=3 ∧ q 6=4)
    (finite : ∀ n, 5<n → n<91 → p n/q n ≤ p (n+1)/q (n+1)) :
    ∀ n, 5<n → p n/q n ≤ p (n+1)/q (n+1) := by
  intro n hn
  by_cases early : n < 91
  · exact finite n hn early
  let t := q (n+1)/q n
  have t1 : 1 ≤ t := (le_div_iff₀ (hq _)).mpr (by simpa using grows n)
  have cap : 11*t ≤ 12 := by
    have h := small_ratios q hq logc 91 (by decide) n (by omega)
    have h0 : q 92/q 91 ≤ 12/11 := (div_le_iff₀ (hq _)).mpr (by linarith)
    change q (n+1)/q n ≤ q 92/q 91 at h
    have final : t≤12/11 := h.trans h0
    linarith
  have local_le (m : ℕ) (hm : 2 ≤ m) (hmn : m ≤ n) (ne : m ≠ 3) :
      0 ≤ q (m+1)-t*q m := by
    by_cases hi : 32 ≤ m
    · have h : t ≤ q (m+1)/q m := small_ratios q hq logc m hi n hmn
      exact sub_nonneg.mpr ((le_div_iff₀ (hq m)).mp h)
    · have mul := mul_le_mul_of_nonneg_right cap (hq m).le
      have h := initial m hm (by omega) ne
      nlinarith
  let J := n/2
  let D (j : ℕ) := p j * (q (n-2*j+1)-t*q (n-2*j))
  have conv_lower : (∑ j ∈ range (J+1), D j) ≤ p (n+1)-t*p n := by
    have next : (∑ j ∈ range (J+1), p j*q (n-2*j+1)) ≤ p (n+1) := by
      conv_rhs => rw [conv]
      calc
        _ = ∑ j ∈ range (J+1), p j*q (n+1-2*j) := by
          apply sum_congr rfl
          intro j hj
          have hj' : j ≤ n/2 := by simpa [J] using hj
          rw [show n-2*j+1 = n+1-2*j by omega]
        _ ≤ _ := sum_le_sum_of_subset_of_nonneg (range_mono (by dsimp [J]; omega))
          (fun j _ _ => mul_nonneg (hp _) (hq _).le)
    have before : t*p n = ∑ j ∈ range (J+1), p j*(t*q (n-2*j)) := by
      conv_lhs => rw [conv n]
      rw [mul_sum]
      apply sum_congr rfl
      intros
      ring
    simp only [D,mul_sub,Finset.sum_sub_distrib]
    linarith
  obtain ⟨q0,q1,q2,q3,q4,q5,q6⟩ := head
  have nonnegD (j : ℕ) (hj : j≤J) (hm : 2 ≤ n-2*j) (ne : n-2*j≠3) : 0≤D j :=
    mul_nonneg (hp _) (local_le _ hm (Nat.sub_le ..) ne)
  have total : 0 ≤ ∑ j ∈ range (J+1),D j := by
    by_cases e : n%2=0
    · obtain ⟨L,hL⟩ := Nat.exists_eq_succ_of_ne_zero (show J≠0 by dsimp [J]; omega)
      have eqn : n=2*(L+1) := by dsimp [J] at hL; omega
      rw [hL,Finset.sum_range_succ,Finset.sum_range_succ]
      have rest : 0 ≤ ∑ j ∈ range L, D j := sum_nonneg (fun j hj =>
        nonnegD j (by rw [hL]; have := mem_range.mp hj; omega)
          (by have := mem_range.mp hj; omega) (by have := mem_range.mp hj; omega))
      have one : D L = p L*(2-t) := by
        simp only [D,show n-2*L=2 by omega,q2,q3]; ring
      have zero : D (L+1) = p (L+1)*(1-t) := by
        simp only [D,show n-2*(L+1)=0 by omega,q0,q1]; ring
      rw [one,zero]
      have a := mul_le_mul_of_nonpos_right (doubling L) (sub_nonpos.mpr t1)
      nlinarith [mul_nonneg (hp L) (show 0 ≤ 4-3*t by linarith)]
    · obtain ⟨L,hL⟩ := Nat.exists_eq_add_of_le (show 2 ≤ J by dsimp [J]; omega)
      have eqn : n=2*(2+L)+1 := by dsimp [J] at hL; omega
      rw [show J=L+2 by omega,Finset.sum_range_succ,Finset.sum_range_succ,Finset.sum_range_succ]
      have rest : 0 ≤ ∑ j ∈ range L, D j := sum_nonneg (fun j hj =>
        nonnegD j (by rw [hL]; have := mem_range.mp hj; omega)
          (by have := mem_range.mp hj; omega) (by have := mem_range.mp hj; omega))
      have five : D L = p L*(4-3*t) := by
        simp only [D,show n-2*L=5 by omega,q5,q6]; ring
      have three : D (L+1) = p (L+1)*(2-2*t) := by
        simp only [D,show n-2*(L+1)=3 by omega,q3,q4]; ring
      have one : D (L+2) = p (L+2)*(1-t) := by
        simp only [D,show n-2*(L+2)=1 by omega,q1,q2]; ring
      rw [five,three,one]
      have a := mul_le_mul_of_nonpos_right (doubling (L+1)) (sub_nonpos.mpr t1)
      have b := mul_le_mul_of_nonpos_right (doubling L) (show 4-4*t≤0 by linarith)
      nlinarith [mul_nonneg (hp L) (show 0≤12-11*t by linarith)]
  have final := sub_nonneg.mp (total.trans conv_lower)
  rw [div_le_div_iff₀ (hq _) (hq _)]
  change q (n+1)/q n * p n ≤ _ at final
  have h := (div_le_iff₀ (hq n)).mp (show q (n+1)*p n/q n ≤ _ by simpa [div_mul_eq_mul_div] using final)
  linarith

#print axioms compare
end PartitionRatio

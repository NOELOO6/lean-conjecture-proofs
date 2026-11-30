import Mathlib

namespace AperyEight

open Polynomial

private theorem central_product_even (n k : ℕ) (hk : 0 < k) :
    2 ∣ n.choose k * (n+k).choose k := by
  have a := Nat.choose_mul (n := n+k) (k := 2*k) (s := k) (by omega)
  rw [show n+k-k=n by omega, show 2*k-k=k by omega, mul_comm ((n+k).choose k)] at a
  rw [← a]
  exact dvd_mul_of_dvd_right (Nat.two_dvd_centralBinom_of_one_le hk) _

/-- The two standard binomial sums for the central Delannoy numbers. -/
theorem delannoy (n : ℕ) : ∑ k ∈ Finset.range (n+1), n.choose k * (n+k).choose k =
    ∑ k ∈ Finset.range (n+1), n.choose k ^ 2 * 2^k := by
  let X : Polynomial ℕ := Polynomial.X
  have expansion : (X+1)^n*(X+Polynomial.C 2)^n =
      ∑ k ∈ Finset.range (n+1), (X+1)^(n+k) * Polynomial.C (n.choose k) := by
    have translate : X+Polynomial.C 2=(X+1)+1 := by
      norm_num
      ring
    rw [translate, add_pow (X+1) (1 : Polynomial ℕ) n, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    rw [pow_add]
    simp [mul_assoc]
  have ec := congrArg (fun p : Polynomial ℕ => p.coeff n) expansion
  simp only [Polynomial.finsetSum_coeff, Polynomial.coeff_mul_C] at ec
  simp only [X, Polynomial.coeff_X_add_one_pow, Nat.choose_symm_add (a:=n)] at ec
  calc
    _ = (((Polynomial.X+1 : Polynomial ℕ)^n*(Polynomial.X+Polynomial.C 2)^n).coeff n) := by
      rw [ec]
      exact Finset.sum_congr rfl fun k _ => Nat.mul_comm _ _
    _ = _ := by
      rw [Polynomial.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
      apply Finset.sum_congr rfl
      intro k hk
      have le := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
      rw [Polynomial.coeff_X_add_one_pow, Polynomial.coeff_X_add_C_pow,
        Nat.sub_sub_self le, Nat.choose_symm le]
      simp only [Nat.cast_id]
      ring

theorem apery_mod_eight (n : ℕ) :
    (∑ k ∈ Finset.range (n+1), (n.choose k : ZMod 8)^2 * ((n+k).choose k : ZMod 8)^2) =
      (5 : ZMod 8)^n := by
  let S (k : ℕ) : ZMod 8 := (n.choose k : ZMod 8) * ((n+k).choose k : ZMod 8)
  have term (k : ℕ) (hk : 0 < k) : (S k)^2 = 2 * S k := by
    obtain ⟨v, ev⟩ := central_product_even n k hk
    have eq : S k = 2 * (v : ZMod 8) := by
      dsimp [S]
      simpa only [Nat.cast_mul, Nat.cast_ofNat] using congrArg (fun z : ℕ => (z : ZMod 8)) ev
    rw [eq]
    exact (by decide : ∀ z : ZMod 8, (2*z)^2=2*(2*z)) _
  have changeSum : ∑ k ∈ Finset.range (n+1), (S k)^2 =
      2 * (∑ k ∈ Finset.range (n+1), S k) - 1 := by
    rw [Finset.sum_range_succ', Finset.sum_range_succ', mul_add, Finset.mul_sum]
    simp_rw [term _ (Nat.succ_pos _)]
    simp [S]
    ring
  have de : (∑ k ∈ Finset.range (n+1), S k) =
      ∑ k ∈ Finset.range (n+1), (n.choose k : ZMod 8)^2 * 2^k := by
    dsimp [S]
    simpa only [Nat.cast_sum, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] using
      congrArg (fun z : ℕ => (z : ZMod 8)) (delannoy n)
  have trunc : 2*(∑ k ∈ Finset.range (n+1), (n.choose k : ZMod 8)^2 * 2^k) =
      2 + 4*(n : ZMod 8)^2 := by
    cases n with
    | zero => norm_num
    | succ j =>
      rw [Finset.sum_range_succ', Finset.sum_range_succ', mul_add, mul_add,
        Finset.mul_sum]
      have zero (i : ℕ) : 2 * (((j+1).choose (i+1+1) : ZMod 8)^2 * 2^(i+1+1))=0 := by
        rw [pow_succ, pow_succ]
        calc _ = (8 : ZMod 8) * (((j+1).choose (i+1+1) : ZMod 8)^2 * 2^i) := by ring
             _ = 0 := by rw [show (8 : ZMod 8)=0 by decide, zero_mul]
      simp only [zero, Finset.sum_const_zero, Nat.choose_one_right, Nat.choose_zero_right,
        Nat.cast_one, pow_one, pow_zero, one_pow, mul_one, zero_add]
      ring
  have five_pow (k : ℕ) : (5 : ZMod 8)^k = 1 + 4*(k : ZMod 8) := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ, ih, Nat.cast_succ]
      exact (by decide : ∀ x : ZMod 8, (1+4*x)*5 = 1+4*(x+1)) _
  calc
    _ = ∑ k ∈ Finset.range (n+1), (S k)^2 := by simp [S, mul_pow]
    _ = _ := by
      rw [changeSum, de, trunc, five_pow]
      exact (by decide : ∀ x : ZMod 8, 2+4*x^2-1=1+4*x) _

end AperyEight

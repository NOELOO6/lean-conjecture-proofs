import OMAStatements.S_mo_491762

namespace SunPaths

open Polynomial Finset OMA.S_mo_491762

def weight (n k i : ℕ) : ℤ :=
  ((n.choose i ^ 2 * n.choose (k-i) ^ 2 * k.choose i : ℕ) : ℤ)

theorem coeff_row (n k : ℕ) :
    (a n).coeff k = ∑ i ∈ range (k+1), weight n k i := by
  classical
  unfold a
  simp only [finsetSum_coeff, coeff_C_mul_X_pow]
  calc
    _ = ∑ i ∈ range (n+1), weight n k i := by
      apply sum_congr rfl
      intro i hi
      by_cases hik : i ≤ k
      · by_cases hji : k-i ≤ n
        · rw [sum_eq_single (k-i)]
          · simp [weight, Nat.add_sub_of_le hik]
          · intro j hj hne
            rw [if_neg (by omega)]
          · intro h
            exact (h (mem_range.mpr (by omega))).elim
        · rw [sum_eq_zero]
          · simp [weight, Nat.choose_eq_zero_of_lt (by omega : n < k-i)]
          · intro j hj
            have := mem_range.mp hj
            rw [if_neg (by omega)]
      · rw [sum_eq_zero]
        · simp [weight, Nat.choose_eq_zero_of_lt (by omega : k < i)]
        · intro j _
          rw [if_neg (by omega)]
    _ = _ := by
      by_cases h : n ≤ k
      · apply sum_subset (range_mono (by omega : n+1 ≤ k+1))
        intro i hi hn
        simp only [mem_range] at *
        simp [weight, Nat.choose_eq_zero_of_lt (by omega : n < i)]
      · symm
        apply sum_subset (range_mono (by omega : k+1 ≤ n+1))
        intro i hi hk
        simp only [mem_range] at *
        simp [weight, Nat.choose_eq_zero_of_lt (by omega : k < i)]

theorem coeff_zero (n : ℕ) : (a n).coeff 0 = 1 := by simp [coeff_row, weight]
theorem coeff_one (n : ℕ) : (a n).coeff 1 = 2*(n:ℤ)^2 := by
  simp [coeff_row, weight, sum_range_succ]
  ring

theorem turan_coeff_zero (n : ℕ) : (a n * a (n+2) - a (n+1)^2).coeff 0 = 0 := by
  simp [coeff_sub, pow_two, coeff_zero]

theorem turan_coeff_one (n : ℕ) : (a n * a (n+2) - a (n+1)^2).coeff 1 = 4 := by
  simp [coeff_sub, pow_two, mul_coeff_one, coeff_zero, coeff_one]
  ring

theorem coeff_above (n k : ℕ) (h : 2*n < k) : (a n).coeff k = 0 := by
  rw [coeff_row]
  apply sum_eq_zero
  intro i hi
  by_cases hin : n < i
  · simp [weight, Nat.choose_eq_zero_of_lt hin]
  · simp [weight, Nat.choose_eq_zero_of_lt (by omega : n < k-i)]

theorem coeff_top (n : ℕ) : (a n).coeff (2*n) = (n.centralBinom : ℤ) := by
  rw [coeff_row, sum_eq_single n]
  · simp [weight, Nat.centralBinom, show 2*n-n=n by omega]
  · intro i hi hne
    by_cases hin : n < i
    · simp [weight, Nat.choose_eq_zero_of_lt hin]
    · simp [weight, Nat.choose_eq_zero_of_lt (by omega : n < 2*n-i)]
  · intro h
    exact (h (mem_range.mpr (by omega))).elim

theorem product_top (n m : ℕ) : (a n * a m).coeff (2*n+2*m) =
    (n.centralBinom : ℤ) * (m.centralBinom : ℤ) := by
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, sum_eq_single (2*n)]
  · simp [coeff_top]
  · intro i hi hne
    by_cases hin : 2*n < i
    · simp [coeff_above n i hin]
    · simp [coeff_above m _ (by omega : 2*m < 2*n+2*m-i)]
  · intro h
    exact (h (mem_range.mpr (by omega))).elim

theorem turan_top_exact (n : ℕ) :
    ((n:ℤ)+2)*(2*n+1) * (a n * a (n+2) - a (n+1)^2).coeff (4*(n+1)) =
      ((n+1).centralBinom : ℤ)^2 := by
  rw [coeff_sub, pow_two (a (n+1)),
    show 4*(n+1)=2*n+2*(n+2) by omega, product_top,
    show 2*n+2*(n+2)=2*(n+1)+2*(n+1) by omega, product_top]
  have h0 := Nat.succ_mul_centralBinom_succ n
  have h1 := Nat.succ_mul_centralBinom_succ (n+1)
  have h0' : ((n:ℤ)+1)*(n+1).centralBinom=2*(2*n+1)*n.centralBinom := by exact_mod_cast h0
  have h1' : (((n:ℤ)+1)+1)*(n+2).centralBinom=2*(2*(n+1)+1)*(n+1).centralBinom := by exact_mod_cast h1
  linear_combination (2*(n:ℤ)+1)*(n.centralBinom:ℤ)*h1' -
    (2*(n:ℤ)+3)*((n+1).centralBinom:ℤ)*h0'

theorem turan_top_pos (n : ℕ) : 0 < (a n * a (n+2) - a (n+1)^2).coeff (4*(n+1)) := by
  have hpos : 0 < ((n+1).centralBinom:ℤ) := by exact_mod_cast Nat.centralBinom_pos (n+1)
  have : 0 < ((n:ℤ)+2)*(2*n+1)*(a n*a (n+2)-a (n+1)^2).coeff (4*(n+1)) := by
    rw [turan_top_exact]; positivity
  exact pos_of_mul_pos_right this (by positivity)

end SunPaths

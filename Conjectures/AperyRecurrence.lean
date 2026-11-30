import Conjectures.AperyCongruenceBridge

namespace AperyRecurrence

open OMA.S_oeis_a228143

private def F (n k : ℕ) : ℚ := (n.choose k : ℚ)^2 * ((n+k).choose k : ℚ)

private theorem down (n k : ℕ) : F n k =
    (((n:ℚ)+1-k)^2 / (((n:ℚ)+1)*(n+k+1))) * F (n+1) k := by
  by_cases h : k ≤ n+1
  · have e := congrArg (fun v : ℕ => (v : ℚ)) (Nat.choose_mul_succ_eq n k)
    push_cast [Nat.cast_sub h] at e
    have b := congrArg (fun v : ℕ => (v : ℚ)) (Nat.choose_mul_succ_eq (n+k) k)
    rw [show n+k+1-k=n+1 by omega, show n+k+1=n+1+k by omega] at b
    push_cast at b
    have div1 : (n.choose k : ℚ) = ((n+1).choose k : ℚ)*((n:ℚ)+1-k)/((n:ℚ)+1) :=
      (eq_div_iff (by positivity)).mpr e
    have div2 : ((n+k).choose k : ℚ) =
        ((n+1+k).choose k : ℚ)*((n:ℚ)+1)/((n:ℚ)+k+1) := by
      apply (eq_div_iff (by positivity)).mpr
      convert b using 1 <;> ring
    simp only [F, div1, div2]
    field_simp
    <;> ring
  · simp [F, Nat.choose_eq_zero_of_lt (by omega : n<k),
      Nat.choose_eq_zero_of_lt (by omega : n+1<k)]

private theorem right (n k : ℕ) (hk : k ≤ n) : F n (k+1) =
    (((n:ℚ)+k+1)*((n:ℚ)-k)^2/((k:ℚ)+1)^3) * F n k := by
  have e := congrArg (fun v : ℕ => (v : ℚ)) (Nat.choose_succ_right_eq n k)
  push_cast [Nat.cast_sub hk] at e
  have b := congrArg (fun v : ℕ => (v : ℚ)) (Nat.add_one_mul_choose_eq (n+k) k)
  push_cast at b
  have div1 : (n.choose (k+1) : ℚ) = (n.choose k : ℚ)*((n:ℚ)-k)/((k:ℚ)+1) :=
    (eq_div_iff (by positivity)).mpr e
  have div2 : ((n+(k+1)).choose (k+1) : ℚ) =
      (((n:ℚ)+k+1)*((n+k).choose k : ℚ))/((k:ℚ)+1) := by
    rw [←Nat.add_assoc]
    exact (eq_div_iff (by positivity)).mpr b.symm
  simp only [F, div1, div2]
  field_simp
  <;> ring

/-- Gosper certificate, expressed relative to the summand at n+1. -/
private def witness (n k : ℕ) : ℚ :=
  (k:ℚ)^3*((k:ℚ)^2+6*k*n+k-11*(n:ℚ)^2-15*n-4) /
    (((k:ℚ)+n)*((n:ℚ)+1)*(k+n+1)) * F (n+1) k

private theorem telescoping (N k : ℕ) (hk : k ≤ N+2) :
    ((N:ℚ)+2)^2*F (N+2) k -(11*((N:ℚ)+1)*((N:ℚ)+2)+3)*F (N+1) k
      -((N:ℚ)+1)^2*F N k =
      witness (N+1) (k+1)-witness (N+1) k := by
  unfold witness
  rw [right (N+2) k hk, down N k, down (N+1) k]
  push_cast
  field_simp
  <;> ring

private theorem sum_to (n N : ℕ) (hn : n+1 ≤ N) :
    ∑ k ∈ Finset.range N, F n k = (apery' n : ℚ) := by
  simp only [apery', Nat.cast_sum, Nat.cast_mul, Nat.cast_pow]
  symm
  apply Finset.sum_subset (Finset.range_mono hn)
  intro k _ hk
  have hk' : n < k := by simpa using hk
  simp [F, Nat.choose_eq_zero_of_lt hk']

theorem recurrence (N : ℕ) :
    ((N:ℚ)+2)^2 * (apery' (N+2) : ℚ) =
    (11*((N:ℚ)+1)*((N:ℚ)+2)+3)*(apery' (N+1) : ℚ) + ((N:ℚ)+1)^2*(apery' N : ℚ) := by
  have eq := Finset.sum_congr (s₁:=Finset.range (N+3)) rfl
    (fun k hk => telescoping N k (by have := Finset.mem_range.mp hk; omega))
  rw [Finset.sum_range_sub] at eq
  simp only [Finset.sum_sub_distrib, ← Finset.mul_sum] at eq
  rw [sum_to _ _ (by omega), sum_to _ _ (by omega), sum_to _ _ (by omega)] at eq
  have last : witness (N+1) (N+3)=0 := by
    simp [witness, F, Nat.choose_eq_zero_of_lt (by omega : N+1+1<N+3)]
  have first : witness (N+1) 0=0 := by simp [witness]
  rw [last, first] at eq
  linarith only [eq]

end AperyRecurrence

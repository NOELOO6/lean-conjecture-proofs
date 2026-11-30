import Mathlib

namespace RemainderProduct

open Finset

/-- All indices giving the eight factors in the congruence class obstruction. -/
private def index (t q : ℕ) : Fin 8 → ℕ :=
  ![10*t, 12*t, 15*t, 20*t, 30*t, 60*t-2*q, 60*t-q, 60*t]

private theorem divides_mod {p k q j m : ℕ}
    (hd : p = k * j + m * q) (hl : m * q < k) : q ∣ p % k := by
  rw [hd, Nat.mul_add_mod, Nat.mod_eq_of_lt hl]
  exact dvd_mul_left q m

theorem obstruction {p q : ℕ} (hq : q.Prime) (hq8 : 8 < q)
    (hlo : 7*q < p) (hhi : p < 8*q) (hcong : q ≡ p [MOD 60]) :
    ¬ (∏ k ∈ Ico 2 p, p % k) ∣ p.factorial := by
  obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' (show q ≤ p by omega)).mp hcong
  have he : p = 60*t+q := by omega
  have hm : StrictMono (index t q) := by
    apply Fin.strictMono_iff_lt_succ.mpr
    intro i
    fin_cases i <;> simp [index] <;> omega
  have hsub : univ.image (index t q) ⊆ Ico 2 p := by
    intro k hk
    obtain ⟨i, _, rfl⟩ := mem_image.mp hk
    fin_cases i <;> simp [index] <;> omega
  have hdvd (i : Fin 8) : q ∣ p % (index t q i) := by
    fin_cases i
    · change q ∣ p % (10*t)
      apply divides_mod (j := 6) (m := 1) <;> omega
    · change q ∣ p % (12*t)
      apply divides_mod (j := 5) (m := 1) <;> omega
    · change q ∣ p % (15*t)
      apply divides_mod (j := 4) (m := 1) <;> omega
    · change q ∣ p % (20*t)
      apply divides_mod (j := 3) (m := 1) <;> omega
    · change q ∣ p % (30*t)
      apply divides_mod (j := 2) (m := 1) <;> omega
    · change q ∣ p % (60*t-2*q)
      apply divides_mod (j := 1) (m := 3) <;> omega
    · change q ∣ p % (60*t-q)
      apply divides_mod (j := 1) (m := 2) <;> omega
    · change q ∣ p % (60*t)
      apply divides_mod (j := 1) (m := 1) <;> omega
  have hprod : q ^ 8 ∣ ∏ k ∈ Ico 2 p, p % k := by
    apply dvd_trans _ (prod_dvd_prod_of_subset _ _ (fun k => p % k) hsub)
    rw [prod_image hm.injective.injOn]
    simpa using prod_dvd_prod_of_dvd (s := (univ : Finset (Fin 8))) (fun _ => q)
      (fun i => p % index t q i) (fun i _ => hdvd i)
  intro h
  have hlow := (hq.pow_dvd_iff_le_factorization p.factorial_ne_zero).mp (hprod.trans h)
  have hsq : p < q ^ 2 := by nlinarith
  rw [Nat.factorization_factorial hq (Nat.log_lt_of_lt_pow (by omega : p ≠ 0) hsq)] at hlow
  have hquot : p / q < 8 := Nat.div_lt_of_lt_mul (by omega)
  simp [show Ico 1 2 = {1} by decide] at hlow
  omega

end RemainderProduct
#print axioms RemainderProduct.obstruction

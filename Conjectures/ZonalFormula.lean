import Conjectures.ZonalProjection
import Mathlib.Data.Nat.Factorial.DoubleFactorial

/-! A finite coefficient formula for arbitrary power-sum profiles and its interpretation in an orthogonal basis. -/
namespace Conjectures.Zonal
open Finset PowerSeries
noncomputable section

def mobius : PowerSeries ℚ := X * (invOneSubPow ℚ 1).val

lemma mobius_cancel : mobius * (1-X) = X := by
  unfold mobius
  rw [mul_assoc]
  have h := (invOneSubPow ℚ 1).val_inv
  rw [invOneSubPow_inv_eq_one_sub_pow,pow_one] at h
  rw [h,mul_one]

lemma substituted_power (r j : ℕ) (hr : 0 < r) :
    coeff j (mobius^r) = if r ≤ j then ((j-1).choose (r-1) : ℚ) else 0 := by
  have hp : ((invOneSubPow ℚ 1).val)^r = (invOneSubPow ℚ r).val := by
    simp [invOneSubPow_eq_inv_one_sub_pow]
  rw [mobius,mul_pow,hp,coeff_X_pow_mul']
  split_ifs with h
  · rw [invOneSubPow_val_eq_mk_sub_one_add_choose_of_pos ℚ r hr,coeff_mk]
    congr 2
    omega
  · rfl

def density {n : ℕ} (p : Nat.Partition n) : ℚ := 2^p.parts.card * z n p.parts

theorem general_formula {n d : ℕ} (f : Profile n) (g : Profile (n+d)) :
    projection (transform d f) g =
      (∑ p : Nat.Partition n, f p * ∑ a : Alloc p d,
        weight p a * g (shape p a) * density (shape p a)) / hall g g := by
  classical
  unfold projection
  congr 1
  change (∑ q : Nat.Partition (n+d), transform d f q * g q * density q) = _
  simp only [transform,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  simp_rw [mul_assoc,Finset.sum_mul]
  rw [← Finset.mul_sum,Finset.sum_comm]
  congr 1
  apply Finset.sum_congr rfl
  intro a _
  simp [ite_mul]

/-- Projection extracts a coefficient in any orthogonal expansion. -/
theorem extracts {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ℕ}
    (b : ι → Profile n) (c : ι → ℚ) (j : ι)
    (perp : ∀ i, i ≠ j → hall (b i) (b j) = 0) (hn : hall (b j) (b j) ≠ 0) :
    projection (fun p => ∑ i, c i * b i p) (b j) = c j := by
  unfold projection
  rw [div_eq_iff hn]
  calc
    _ = ∑ i, c i * hall (b i) (b j) := by
      unfold hall
      simp only [Finset.mul_sum,Finset.sum_mul]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro p _
      ring
    _ = _ := by
      apply Finset.sum_eq_single j
      · intro i _ hij
        rw [perp i hij,mul_zero]
      · simp

lemma odd_double (n : ℕ) : oddProduct n = Nat.doubleFactorial (2*n-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ n =>
      rw [oddProduct,ih,show 2*(n+1+1)-1 = (2*(n+1)-1)+2 by omega,Nat.doubleFactorial_add_two]
      congr 1

theorem row_double {n d : ℕ} (hn : 0 < n) :
    projection (transform d (row n)) (row (n+d)) =
      ((n+d-1).choose (n-1) : ℚ) * Nat.doubleFactorial (2*n-1) /
        Nat.doubleFactorial (2*(n+d)-1) := by
  simpa only [odd_double] using row_coefficient (d:=d) hn
end
end Conjectures.Zonal

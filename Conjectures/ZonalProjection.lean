import Conjectures.ZonalNorm
import Conjectures.ZonalSubstitution

/-! The projections of the substituted integral zonal polynomials onto pure rows and columns. -/
namespace Conjectures.Zonal
open Finset
noncomputable section

def rowScale (n : ℕ) : ℚ := (2:ℚ)^n * n.factorial

/-- Power-sum coefficients of the integral Jack polynomial indexed by a single row at α = 2. -/
def row (n : ℕ) : Profile n := fun p => rowScale n / (2^p.parts.card * z n p.parts)

/-- Power-sum coefficients of the integral Jack polynomial indexed by a single column at α = 2. -/
def col (n : ℕ) : Profile n := fun p => (-1:ℚ)^(n+p.parts.card) * n.factorial / z n p.parts

/-- The Jack scalar product at parameter 2 in power-sum coordinates. -/
def hall {n : ℕ} (f g : Profile n) : ℚ :=
  ∑ p : Nat.Partition n, f p * g p * (2^p.parts.card * z n p.parts)

def projection {n : ℕ} (f g : Profile n) : ℚ := hall f g / hall g g

def colWeight (n l : ℕ) : ℚ := (-1:ℚ)^(n+l) * 2^l

lemma hall_row {n : ℕ} (f : Profile n) :
    hall f (row n) = rowScale n * ∑ p : Nat.Partition n, f p := by
  rw [hall,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro p _
  unfold row
  field_simp [(z_pos n p.parts).ne']

lemma hall_col {n : ℕ} (f : Profile n) :
    hall f (col n) = n.factorial * ∑ p : Nat.Partition n, f p * colWeight n p.parts.card := by
  rw [hall,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro p _
  unfold col colWeight
  field_simp [(z_pos n p.parts).ne']

lemma sum_row (n : ℕ) : ∑ p : Nat.Partition n, row n p = (oddProduct n : ℚ) := by
  rw [← row_mass (N:=n) (le_refl n),K,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro p _
  simp [row,rowScale,mass]
  ring

lemma sum_col (n : ℕ) :
    ∑ p : Nat.Partition n, col n p * colWeight n p.parts.card = ((n+1).factorial : ℚ) := by
  rw [← col_mass (N:=n) (le_refl n),K,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro p _
  have h : (-1 : ℚ)^(n+p.parts.card) * (-1)^(n+p.parts.card) = 1 := by rw [← mul_pow]; norm_num
  unfold col colWeight mass
  linear_combination (n.factorial * (2:ℚ)^p.parts.card / z n p.parts) * h

lemma transformed_row {n d : ℕ} (hn : 0 < n) :
    (∑ q : Nat.Partition (n+d), transform d (row n) q) =
    ((n-1+d).choose (n-1) : ℚ) * oddProduct n := by
  simpa only [mul_one,sum_row] using moment (d:=d) hn (row n) (fun _ => 1)

lemma transformed_col {n d : ℕ} (hn : 0 < n) :
    (∑ q : Nat.Partition (n+d), transform d (col n) q * colWeight (n+d) q.parts.card) =
      (-1:ℚ)^d * ((n-1+d).choose (n-1) : ℚ) * (n+1).factorial := by
  have h (l : ℕ) : colWeight (n+d) l = (-1:ℚ)^d * colWeight n l := by
    unfold colWeight
    rw [show n+d+l = d+(n+l) by omega,pow_add]
    ring
  simp_rw [h,← mul_left_comm,← Finset.mul_sum]
  rw [moment hn,sum_col]
  ring

theorem row_coefficient {n d : ℕ} (hn : 0 < n) :
    projection (transform d (row n)) (row (n+d)) =
      ((n+d-1).choose (n-1) : ℚ) * oddProduct n / oddProduct (n+d) := by
  rw [projection,hall_row,hall_row,transformed_row hn,sum_row]
  rw [show n+d-1 = n-1+d by omega]
  have hr : rowScale (n+d) ≠ 0 := by unfold rowScale; positivity
  field_simp [hr,(Nat.cast_ne_zero.mpr (odd_pos (n+d)).ne' : (oddProduct (n+d):ℚ) ≠ 0)]

theorem col_coefficient {n d : ℕ} (hn : 0 < n) :
    projection (transform d (col n)) (col (n+d)) =
      (-1:ℚ)^(n+(n+d)) * ((n+d-1).choose (n-1) : ℚ) * (n+1).factorial / (n+d+1).factorial := by
  rw [projection,hall_col,hall_col,transformed_col hn,sum_col]
  rw [show n+d-1 = n-1+d by omega]
  have he : (-1:ℚ)^(n+(n+d)) = (-1)^d := by
    rw [show n+(n+d) = 2*n+d by omega,pow_add,pow_mul]
    norm_num
  rw [he]
  have h1 : ((n+d).factorial : ℚ) ≠ 0 := by positivity
  have h2 : ((n+d+1).factorial : ℚ) ≠ 0 := by positivity
  field_simp [h1,h2]

end
end Conjectures.Zonal

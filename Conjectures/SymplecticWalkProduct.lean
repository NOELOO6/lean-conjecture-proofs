import Conjectures.SymplecticWalkDimensions

/-! Evaluate the Weyl quotient and telescope its triangular denominator. -/
namespace Conjectures.SymplecticWalk
open Finset
noncomputable section

def coord {n : ℕ} (i : Fin n) : ℚ := i.val+1

lemma coord_pos {n : ℕ} (i : Fin n) : 0 < coord i := by unfold coord; positivity
lemma coord_lt {n : ℕ} {i j : Fin n} (h : i<j) : coord i < coord j := by
  unfold coord
  have hc : (i.val : ℚ) < (j.val : ℚ) := Nat.cast_lt.mpr (show i.val < j.val from h)
  linarith

def factor {n : ℕ} (k : ℕ) (i j : Fin n) : ℚ :=
  (k+coord i+coord j)/(coord i+coord j)

lemma pair_ratio {n : ℕ} (k : ℕ) (i j : Fin n) (h : i<j) :
    ((coord j + k/2)^2 - (coord i + k/2)^2)/(coord j^2-coord i^2) = factor k i j := by
  have h1 := coord_pos i
  have h2 := coord_pos j
  have h3 := coord_lt h
  have h4 : coord j^2-coord i^2 ≠ 0 := by nlinarith
  have h5 : coord i+coord j ≠ 0 := by linarith
  unfold factor
  field_simp [h4,h5]
  ring

lemma diag_ratio {n : ℕ} (k : ℕ) (i : Fin n) :
    (coord i + k/2)/coord i = factor k i i := by
  have h1 := coord_pos i
  have h2 : coord i+coord i ≠ 0 := by linarith
  unfold factor
  field_simp [h1.ne',h2]
  ring

lemma swap_strict {n : ℕ} (f : Fin n → Fin n → ℚ) :
    (∏ i, ∏ j ∈ Ioi i, f i j) = ∏ j, ∏ i ∈ Iio j, f i j := by
  classical
  have hl (i : Fin n) : (∏ j ∈ Ioi i, f i j) = ∏ j, if i<j then f i j else 1 := by
    rw [← Finset.prod_filter]
    congr 1
    ext j; simp
  have hr (j : Fin n) : (∏ i ∈ Iio j, f i j) = ∏ i, if i<j then f i j else 1 := by
    rw [← Finset.prod_filter]
    congr 1
    ext i; simp
  simp_rw [hl,hr]
  rw [Finset.prod_comm]

lemma ratio (n k : ℕ) :
    oddDet (shift (start n) (k/2)) / base n = ∏ j : Fin n, ∏ i ∈ Iic j, factor k i j := by
  have es (i : Fin n) : (start n i : ℚ) = coord i := by simp [start,coord]
  unfold base
  simp only [odd_product,shift,es]
  rw [mul_div_mul_comm,← Finset.prod_div_distrib,← Finset.prod_div_distrib]
  simp_rw [← Finset.prod_div_distrib,diag_ratio]
  have hp (i : Fin n) : (∏ j ∈ Ioi i,
      ((coord j+k/2)^2-(coord i+k/2)^2)/(coord j^2-coord i^2)) =
      ∏ j ∈ Ioi i, factor k i j := Finset.prod_congr rfl (fun j hj => pair_ratio k i j (mem_Ioi.mp hj))
  simp_rw [hp]
  rw [swap_strict,← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro j _
  rw [Finset.Iic_eq_cons_Iio, Finset.prod_cons]

lemma rational_telescope (b : ℚ) (hb : 0 < b) (m : ℕ) :
    (∏ r ∈ range m, (b+r+1)/(b+r)) = (b+m)/b := by
  induction m with
  | zero => simp [hb.ne']
  | succ m ih =>
    rw [Finset.prod_range_succ,ih,Nat.cast_succ]
    have h : b+(m:ℚ) ≠ 0 := by positivity
    field_simp [hb.ne',h]
    ring

lemma column_telescope {n : ℕ} (j : Fin n) :
    (∏ i ∈ Iic j, (coord i+coord j)/(coord i+coord j-1)) = 2 := by
  have e : (∏ i ∈ Iic j, (coord i+coord j)/(coord i+coord j-1)) =
      ∏ r ∈ range (j.val+1), (coord j+r+1)/(coord j+r) := by
    apply Finset.prod_bij (fun i _ => i.val)
    · intro i hi
      have h : i ≤ j := mem_Iic.mp hi
      exact mem_range.mpr (Nat.lt_succ_of_le h)
    · intro i _ i' _ eq
      exact Fin.ext eq
    · intro a ha
      have h := mem_range.mp ha
      exact ⟨⟨a,by omega⟩,mem_Iic.mpr (by exact Nat.le_of_lt_succ h),rfl⟩
    · intro i _
      unfold coord
      ring_nf
  rw [e,rational_telescope _ (coord_pos j)]
  unfold coord
  push_cast
  have h : (j.val:ℚ)+1 ≠ 0 := by positivity
  field_simp
  ring

def dimensionProduct (n k : ℕ) : ℚ := (2:ℚ)^(n*(k-1)) *
  ∏ j : Fin n, ∏ i ∈ Iic j, ((k:ℚ)+coord i+coord j)/(coord i+coord j-1)

lemma final_product (n k : ℕ) (hk : 0<k) :
    (2:ℚ)^(n*k) * ∏ j : Fin n, ∏ i ∈ Iic j, factor k i j = dimensionProduct n k := by
  have one (i j : Fin n) : ((k:ℚ)+coord i+coord j)/(coord i+coord j-1) =
      factor k i j * ((coord i+coord j)/(coord i+coord j-1)) := by
    have h : coord i+coord j ≠ 0 := (add_pos (coord_pos _) (coord_pos _)).ne'
    unfold factor
    field_simp [h]
  unfold dimensionProduct
  simp_rw [one,Finset.prod_mul_distrib,column_telescope]
  simp only [Finset.prod_const,Finset.card_univ,Fintype.card_fin]
  rw [show n*k = n*(k-1)+n by rw [← Nat.mul_succ]; congr 1; omega,pow_add]
  ring

theorem dimension_identity (n k : ℕ) (hk : 0<k) :
    (∑ lam ∈ rectangle n k, (glTranspose lam : ℚ)*spDimension lam) = dimensionProduct n k := by
  rw [sum_by_tableaux,walk_formula _ _ (start_strict n),mul_div_assoc,ratio,final_product n k hk]

/-- The positive-root Weyl numerator for type C, up to the common factor 2ⁿ. -/
def weylNumerator {n : ℕ} (u : Fin n → ℚ) : ℚ :=
  (∏ i, u i) * ∏ i : Fin n, ∏ j ∈ Ioi i, (u j^2-u i^2)

def weylDimension {n k : ℕ} (lam : Shape n k) : ℚ :=
  weylNumerator (fun i => (start n i + (lam i).val : ℕ)) /
    weylNumerator (fun i => (start n i : ℚ))

theorem unrestricted (n k : ℕ) (hk : 0<k) :
    (∑ lam ∈ rectangle n k, (glTranspose lam : ℚ)*weylDimension lam) =
      dimensionProduct n k := by
  simpa only [weylDimension,weylNumerator,spDimension,numerator,base,odd_product]
    using dimension_identity n k hk

end
end Conjectures.SymplecticWalk

import Conjectures.SelfSchurDimension

/-! A single marked determinant for the sum of self-conjugate Schur functions. -/
namespace Conjectures.SelfSchur
open Finset Matrix MvPolynomial Conjectures.StirlingMinors
noncomputable section
variable {K : Type*} [CommRing K] [Algebra ℚ K]

def complete {R : Type*} [CommRing R] : List R → ℕ → R
  | [], d => if d=0 then 1 else 0
  | a::as, d => ∑ j ∈ range (d+1), a^j * complete as (d-j)

def hEntry {R : Type*} [CommRing R] (x : List R) (r j : ℕ) :=
  if j≤r then complete x (r-j) else 0

def positions {n : ℕ} (s : Diagram n) (i : Fin n) : ℕ := (index s i).val

def schur {R : Type*} [CommRing R] {n : ℕ} (x : List R) (s : Diagram n) : R :=
  (Matrix.of fun i j : Fin n => hEntry x (positions s i) j.val).det

def weight {n : ℕ} (s : Diagram n) : ℚ :=
  (standard (boxes (positions s)) (positions s) : ℚ) / (boxes (positions s)).factorial

def kernel {n : ℕ} (x : Fin n → K) : Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K) :=
  Matrix.of fun i j => ∑ r : Slot n, X (color r) *
    C (algebraMap ℚ K (factEntry r i) * hEntry (List.ofFn x) r j)

/-- The weighted sum on the left is the finite-alphabet specialization of the symmetric series. -/
theorem closed_formula {n : ℕ} (x : Fin n → K) :
    (∑ s : Diagram n, if selfConjugate s then
        algebraMap ℚ K (weight s) * schur (List.ofFn x) s else 0) =
      MvPolynomial.coeff (ones n) (kernel x).det := by
  classical
  let A : Matrix (Fin n) (Slot n) (MvPolynomial (Fin n) K) :=
    Matrix.of fun i r => X (color r) * C (algebraMap ℚ K (factEntry r i))
  let B : Matrix (Slot n) (Fin n) (MvPolynomial (Fin n) K) :=
    Matrix.of fun r j => C (hEntry (List.ofFn x) r j)
  have hk : kernel x = A*B := by
    ext i j : 1
    simp only [kernel,A,B,Matrix.mul_apply,Matrix.of_apply,map_mul,mul_assoc]
  rw [hk,cauchy_binet,MvPolynomial.coeff_sum]
  apply Finset.sum_congr rfl
  intro s _
  have hm : (∑ i : Fin n, Finsupp.single (color (index s i)) 1) = mask s := by
    classical
    rw [mask,← Finset.image_orderEmbOfFin_univ s.val s.property,Finset.sum_image]
    · rfl
    · exact (index s).injective.injOn
  have hp : (∏ i : Fin n, (X (color (index s i)) : MvPolynomial (Fin n) K)) =
      monomial (mask s) 1 := by
    rw [← hm,monomial_sum_one]
    rfl
  let f : ℚ →+* MvPolynomial (Fin n) K := C.comp (algebraMap ℚ K)
  have ha : (A.submatrix id (index s)).det =
      monomial (mask s) 1 * C (algebraMap ℚ K (aitken (positions s))) := by
    change (Matrix.of fun i j : Fin n => X (color (index s j)) *
      ((factMatrix (positions s)).map f) i j).det = _
    rw [Matrix.det_mul_row,hp]
    exact congrArg (fun z => monomial (mask s) 1 * z) (f.map_det (factMatrix (positions s))).symm
  have hb : (B.submatrix (index s) id).det = C (schur (List.ofFn x) s) := by
    exact (C.map_det (Matrix.of fun i j : Fin n =>
      hEntry (List.ofFn x) (positions s i) j.val)).symm
  have hw : weight s = aitken (positions s) :=
    normalized_count _ (Fin.val_strictMono.comp (index s).strictMono)
  rw [ha,hb,mul_assoc,← map_mul,mul_comm (monomial (mask s) 1), C_mul_monomial,mul_one,coeff_monomial,hw]
  simp only [mask_iff]

end
end Conjectures.SelfSchur

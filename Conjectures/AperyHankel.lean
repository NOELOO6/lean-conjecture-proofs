import Mathlib

namespace AperyHankel

/-- A geometric progression modulo M forces a full power of M in each Hankel determinant. -/
theorem geometric_hankel_dvd (f : ℕ → ℕ) (M c : ℤ)
    (h : ∀ k, M ∣ (f (k+1) : ℤ) - c * (f k : ℤ)) (n : ℕ) :
    M^n ∣ (Matrix.of fun i j : Fin (n+1) => (f (i.val+j.val) : ℤ)).det := by
  classical
  let A : Matrix (Fin (n+1)) (Fin (n+1)) ℤ :=
    Matrix.of fun i j => (f (i.val+j.val) : ℤ)
  let D : Matrix (Fin (n+1)) (Fin (n+1)) ℤ :=
    Matrix.of fun i j => Fin.cases (A 0 j)
      (fun k => ((f (k.val+j.val+1) : ℤ) - c * (f (k.val+j.val) : ℤ)) / M) i
  let v : Fin (n+1) → ℤ := Fin.cases 1 (fun _ => M)
  let B : Matrix (Fin (n+1)) (Fin (n+1)) ℤ := Matrix.of fun i j => v i * D i j
  have eq : A.det = B.det := by
    apply Matrix.det_eq_of_forall_row_eq_smul_add_pred (fun _ => c)
    · intro j
      simp [B, D, v]
    · intro i j
      change (f (i.val+1+j.val) : ℤ) =
        M * (((f (i.val+j.val+1) : ℤ) - c * (f (i.val+j.val) : ℤ)) / M) +
          c * (f (i.val+j.val) : ℤ)
      rw [mul_comm M, Int.ediv_mul_cancel (h _), Nat.add_right_comm i.val 1 j.val]
      ring
  have fact : B.det = M^n * D.det := by
    change (Matrix.of fun i j => v i * D i j).det = _
    rw [Matrix.det_mul_column, Fin.prod_univ_succ]
    simp [v]
  exact ⟨D.det, eq.trans fact⟩

theorem anti_isometry_singular {K : Type*} [Field K] {n : ℕ}
    (odd : Odd n) (two : (2 : K) ≠ 0) (H G : Matrix (Fin n) (Fin n) K)
    (detG : G.det = 1) (conj : G.transpose * H * G = -H) : H.det = 0 := by
  have e := congrArg Matrix.det conj
  simp only [Matrix.det_mul, Matrix.det_transpose, detG, one_mul, mul_one,
    Matrix.det_neg, Fintype.card_fin, odd.neg_one_pow, neg_one_mul] at e
  apply (mul_eq_zero.mp (show 2 * H.det = 0 by linear_combination e)).resolve_left two

theorem skew_singular {K : Type*} [Field K] {n : ℕ}
    (odd : Odd n) (two : (2 : K) ≠ 0) (H : Matrix (Fin n) (Fin n) K)
    (skew : H.transpose = -H) : H.det = 0 := by
  have e := congrArg Matrix.det skew
  simp only [Matrix.det_transpose, Matrix.det_neg, Fintype.card_fin, odd.neg_one_pow,
    neg_one_mul] at e
  apply (mul_eq_zero.mp (show 2 * H.det = 0 by linear_combination e)).resolve_left two

end AperyHankel


open MeasureTheory Filter
open scoped BigOperators Matrix

namespace AperyHankel

/-- An atomless probability measure with all moments finite has strictly positive Hankel determinants. -/
theorem moment_hankel_positive (f : ℕ → ℕ) (μ : Measure ℝ)
    [IsProbabilityMeasure μ] [NullSingletonClass μ]
    (integ : ∀ k : ℕ, Integrable (fun t : ℝ => t^k) μ)
    (mom : ∀ k : ℕ, ∫ t : ℝ, t^k ∂μ = (f k : ℝ)) (n : ℕ) :
    0 < (Matrix.of fun i j : Fin (n+1) => (f (i.val+j.val) : ℤ)).det := by
  classical
  let A : Matrix (Fin (n+1)) (Fin (n+1)) ℝ :=
    Matrix.of fun i j => (f (i.val+j.val) : ℝ)
  have PD : A.PosDef := by
    apply Matrix.posDef_iff_dotProduct_mulVec.mpr
    constructor
    · ext i j
      simp [A, Matrix.conjTranspose_apply, Nat.add_comm]
    · intro v hv
      let P : Polynomial ℝ := ∑ i : Fin (n+1), Polynomial.monomial i.val (v i)
      have p_ne : P ≠ 0 := by
        intro eq
        apply hv
        funext i
        have val := congrArg (fun p : Polynomial ℝ => p.coeff i.val) eq
        simpa [P, Polynomial.finsetSum_coeff, Polynomial.coeff_monomial,
          Fin.val_inj] using val
      have eval (t : ℝ) : P.eval t = ∑ i : Fin (n+1), v i * t^i.val := by
        simp [P, Polynomial.eval_finsetSum, Polynomial.eval_monomial]
      let term (i j : Fin (n+1)) (t : ℝ) := (v i * v j) * t^(i.val+j.val)
      have square (t : ℝ) : (P.eval t)^2 = ∑ i, ∑ j, term i j t := by
        rw [eval, pow_two, Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro i _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        simp only [term, pow_add]
        ring
      have it (i j) : Integrable (term i j) μ := (integ _).const_mul _
      have ir (i) : Integrable (fun t => ∑ j, term i j t) μ :=
        integrable_finsetSum _ fun j _ => it i j
      have isq : Integrable (fun t => (P.eval t)^2) μ := by
        simp_rw [square]
        exact integrable_finsetSum _ fun i _ => ir i
      have roots := (Polynomial.finite_setOfPred_isRoot p_ne).countable.ae_notMem μ
      have pos : 0 < ∫ t, (P.eval t)^2 ∂μ := by
        apply lt_of_le_of_ne (integral_nonneg fun _ => sq_nonneg _) 
        intro eq
        have zero := (integral_eq_zero_iff_of_nonneg (fun _ => sq_nonneg _) isq).mp eq.symm
        obtain ⟨t, ht, hz⟩ := (roots.and zero).exists
        apply ht
        change P.eval t = 0
        change (P.eval t)^2 = 0 at hz
        exact (pow_eq_zero_iff (by decide : 2 ≠ 0)).mp hz
      have val : (∫ t, (P.eval t)^2 ∂μ) = star v ⬝ᵥ (A *ᵥ v) := by
        simp_rw [square]
        rw [integral_finsetSum _ fun i _ => ir i]
        simp only [dotProduct, Matrix.mulVec, Pi.star_apply, star_trivial, A, Matrix.of_apply]
        apply Finset.sum_congr rfl
        intro i _
        rw [integral_finsetSum _ fun j _ => it i j, Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        simp only [term, integral_const_mul, mom]
        ring
      rwa [← val]
  have det_pos := PD.det_pos
  have cast : ((Matrix.of fun i j : Fin (n+1) => (f (i.val+j.val) : ℤ)).det : ℝ) = A.det := by
    rw [Int.cast_det]
    congr 1
  rw [← cast] at det_pos
  exact_mod_cast det_pos

end AperyHankel

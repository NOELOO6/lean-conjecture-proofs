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

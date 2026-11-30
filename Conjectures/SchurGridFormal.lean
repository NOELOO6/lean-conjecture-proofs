import Conjectures.SchurGridExpansion

namespace Conjectures.SchurGrid

lemma map_choose {K L : Type*} [Field K] [Field L] [CharZero K] [CharZero L]
    (f : K →+* L) (x : K) (n : ℕ) : f (Ring.choose x n)=Ring.choose (f x) n := by
  have hp (p : Polynomial ℤ) : f (p.smeval x)=p.smeval (f x) := by
    rw [←Polynomial.aeval_eq_smeval,←Polynomial.aeval_eq_smeval,Polynomial.aeval_def,Polynomial.aeval_def,
      Polynomial.hom_eval₂]
    congr 1
    exact Subsingleton.elim _ _
  have h := congrArg f (Ring.descPochhammer_eq_factorial_smul_choose x n)
  rw [hp,Ring.descPochhammer_eq_factorial_smul_choose,nsmul_eq_mul,nsmul_eq_mul,map_mul,map_natCast] at h
  exact mul_left_cancel₀ (show (n.factorial:L)≠0 by exact_mod_cast Nat.factorial_ne_zero n) h.symm

lemma map_coefficient {K L : Type*} [Field K] [Field L] [CharZero K] [CharZero L]
    (f : K →+* L) {m n : ℕ} (d : ℕ) (w : K) (l : Label m n) :
    f (schurCoeff d w l)=schurCoeff d (f w) l := by
  classical
  simp only [schurCoeff,signedWeight,sortSign,sgn,weight,cellWeight,map_sum,map_prod,map_mul,map_pow,
    map_choose,map_neg,map_one,map_natCast,map_intCast]

abbrev CoordinateRing (m n : ℕ) := MvPolynomial (Fin m ⊕ Fin n) ℂ
abbrev CoordinateField (m n : ℕ) := FractionRing (CoordinateRing m n)

noncomputable def variableAt {m n : ℕ} (i : Fin m ⊕ Fin n) : CoordinateField m n :=
  algebraMap (CoordinateRing m n) (CoordinateField m n) (MvPolynomial.X i)
noncomputable def xvar (m n : ℕ) (i : Fin m) : CoordinateField m n := variableAt (Sum.inl i)
noncomputable def yvar (m n : ℕ) (i : Fin n) : CoordinateField m n := variableAt (Sum.inr i)

lemma independentVars (m n : ℕ) : Function.Injective (variableAt (m:=m) (n:=n)) :=
  (IsFractionRing.injective (CoordinateRing m n) (CoordinateField m n)).comp MvPolynomial.X_injective

/-- The formal bivariate Schur expansion, valid coefficientwise for every complex exponent.
The Vandermondes of the independent indeterminates are nonzero in the rational function field. -/
theorem formal_expansion (m n d : ℕ) (w : ℂ) :
    let z := algebraMap ℂ (CoordinateField m n) w
    productCoeff d z (xvar m n) (yvar m n) =
      ∑ l ∈ labels m n d, algebraMap ℂ (CoordinateField m n) (schurCoeff d w l) * schur (xvar m n) l.1 * schur (yvar m n) l.2 := by
  dsimp only
  simp_rw [map_coefficient]
  apply schur_expansion
  · exact Matrix.det_vandermonde_ne_zero_iff.mpr ((independentVars m n).comp Sum.inl_injective)
  · exact Matrix.det_vandermonde_ne_zero_iff.mpr ((independentVars m n).comp Sum.inr_injective)

end Conjectures.SchurGrid

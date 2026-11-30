import Conjectures.DeltaModel

namespace Conjectures.ExcedanceDelta
open Polynomial Finset
noncomputable section

/-- Extend assigned values of the monomials to a linear map on polynomials. -/
def extend {M : Type*} [AddCommMonoid M] [Module ℝ M] (v : ℕ → M) : ℝ[X] →ₗ[ℝ] M :=
  Polynomial.lsum fun n => (LinearMap.id : ℝ →ₗ[ℝ] ℝ).smulRight (v n)

lemma extend_mono {M : Type*} [AddCommMonoid M] [Module ℝ M] (v : ℕ → M)
    (n : ℕ) (r : ℝ) : extend v (monomial n r) = r • v n := by
  simp [extend, Polynomial.lsum, sum_monomial_index]

lemma extend_pow {M : Type*} [AddCommMonoid M] [Module ℝ M] (v : ℕ → M) (n : ℕ) :
    extend v (X^n) = v n := by rw [←monomial_one_right_eq_X_pow, extend_mono, one_smul]

def moment (a : ℕ → ℝ) (b : ℕ) : ℝ[X] →ₗ[ℝ] ℝ := extend (fun t => a (2^t*b))

@[simp] lemma moment_Cmul (a : ℕ → ℝ) (b : ℕ) (c : ℝ) (f : ℝ[X]) :
    moment a b (C c*f) = c*moment a b f := by
  rw [←smul_eq_C_mul, map_smul]; rfl

@[simp] lemma moment_pow (a : ℕ → ℝ) (b t : ℕ) :
    moment a b (X^t) = a (2^t*b) := extend_pow _ _

theorem moment_shift (a : ℕ → ℝ) (b : ℕ) (f : ℝ[X]) :
    moment a (2*b) f = moment a b (X*f) := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg => simp [mul_add, hf, hg]
  | monomial n c =>
    simp only [X_mul_monomial, moment, extend_mono]
    rw [show 2^n*(2*b) = 2^(n+1)*b by ring]

theorem moment_initial {a : ℕ → ℝ} (ha : a 0=1) (f : ℝ[X]) :
    moment a 0 f = f.eval 1 := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg => simp [hf,hg]
  | monomial n c => simp [moment, extend_mono, ha]

def kernel (p q : ℝ) : ℕ → ℝ[X]
  | 0 => 1
  | n+1 => (C p+X)*kernel p q n + C q*X^(n+1)

def advance (p q : ℝ) : ℝ[X] →ₗ[ℝ] ℝ[X] :=
  extend (fun n => X*kernel p q n)

@[simp] lemma advance_Cmul (p q c : ℝ) (f : ℝ[X]) :
    advance p q (C c*f) = C c*advance p q f := by
  rw [←smul_eq_C_mul, map_smul, smul_eq_C_mul]

@[simp] lemma advance_one (p q : ℝ) : advance p q 1 = X := by
  simpa [advance,kernel] using (extend_pow (fun n => (X:ℝ[X])*kernel p q n) 0)

/-- The transfer operator is determined by this multiplication identity, even when p=0. -/
theorem advance_X (p q : ℝ) (f : ℝ[X]) :
    advance p q (X*f) = (C p+X)*advance p q f + C q*X^2*f := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg => simp only [mul_add, map_add, hf, hg]; ring
  | monomial n c =>
    rw [X_mul_monomial]
    simp only [advance, extend_mono, smul_eq_C_mul, kernel]
    rw [←C_mul_X_pow_eq_monomial, pow_succ]
    ring

section
variable {a : ℕ → ℝ} {p q : ℝ}
variable (ho : ∀ n, a (2*n+1) = a n)
variable (he : ∀ i b, a (2^(i+1)*(2*b+1)) =
  p*a (2^i*(2*b+1))+q*a (2^(i+1)*b)+a (2^i*(4*b+1)))

include ho he

theorem odd_kernel (t b : ℕ) : a (2^t*(2*b+1)) = moment a b (kernel p q t) := by
  induction t generalizing b with
  | zero =>
    simpa only [pow_zero, one_mul, kernel] using (ho b).trans
      ((show moment a b 1 = a b by simpa using moment_pow a b 0).symm)
  | succ t ih =>
    rw [he, kernel, add_mul, map_add, map_add, moment_Cmul, moment_Cmul, moment_pow,
      ←moment_shift, ←ih, ←ih]
    rw [show 4*b+1 = 2*(2*b)+1 by ring]
    ring

theorem append_pair (b : ℕ) (f : ℝ[X]) :
    moment a (4*b+1) f = moment a b (advance p q f) := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg => simp [hf,hg]
  | monomial t c =>
    simp only [moment, advance, extend_mono]
    change c*a (2^t*(4*b+1)) = moment a b (c • (X*kernel p q t))
    rw [map_smul, ←moment_shift, ←odd_kernel ho he, show 4*b+1 = 2*(2*b)+1 by ring]
    rfl

end
end
end Conjectures.ExcedanceDelta

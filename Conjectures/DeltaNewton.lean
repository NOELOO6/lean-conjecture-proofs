import Conjectures.DeltaMoments

namespace Conjectures.ExcedanceDelta
open Polynomial
noncomputable section

def lambda (p : ℝ) (j : ℕ) : ℝ := 1+j*p

def basis (p : ℝ) : ℕ → ℝ[X]
  | 0 => 1
  | j+1 => (X-C (lambda p j))*basis p j

def upper (q : ℝ) (j : ℕ) : ℝ := 1+j*q

def diagWeight (p q : ℝ) (j : ℕ) : ℝ := 1+2*j*(p+q)+j*(2*(j:ℝ)-1)*p*q

def lower (p q : ℝ) (j : ℕ) : ℝ := j*(1+((j:ℝ)-1)*p)*(p+q+((j:ℝ)-1)*p*q)

lemma advance_factor (p q l : ℝ) (f : ℝ[X]) :
    advance p q ((X-C l)*f) =
      (X+C p-C l)*advance p q f + C q*X^2*f := by
  rw [sub_mul, map_sub, advance_X, advance_Cmul]
  ring

lemma newton_step (p q : ℝ) (j : ℕ) :
    advance p q (basis p (j+1)) = X*basis p (j+1) +
      ((j+1:ℕ):ℝ[X])*X*(C p+C q*X)*basis p j := by
  induction j with
  | zero =>
    conv_lhs => rw [basis, advance_factor]
    simp [basis,lambda]; ring
  | succ j ih =>
    conv_lhs => rw [basis, advance_factor, ih]
    simp only [basis, lambda, Nat.cast_succ, map_add, map_mul, map_one, map_natCast]
    ring

@[simp] lemma initial_basis (p : ℝ) (j : ℕ) :
    (basis p j).eval 1 = if j=0 then 1 else 0 := by
  induction j with
  | zero => simp [basis]
  | succ j ih => cases j <;> simp_all [basis,lambda]

lemma base_expansion (p q : ℝ) :
    advance p q (basis p 0) =
      C (upper q 0)*basis p 1 + C (diagWeight p q 0)*basis p 0 := by
  simp [basis,lambda,upper,diagWeight]

/-- Matrix of the binary recurrence in the Newton basis. -/
theorem newton_expansion (p q : ℝ) (j : ℕ) :
    advance p q (basis p (j+1)) =
      C (upper q (j+1))*basis p (j+2) + C (diagWeight p q (j+1))*basis p (j+1) +
        C (lower p q (j+1))*basis p j := by
  rw [newton_step]
  simp [basis, lambda, upper, diagWeight, lower]
  have hc : C (2:ℝ) = (2:ℝ[X]) := by
    rw [show (2:ℝ)=1+1 by norm_num,map_add,map_one] <;> norm_num
  simp only [hc]
  ring

end
end Conjectures.ExcedanceDelta

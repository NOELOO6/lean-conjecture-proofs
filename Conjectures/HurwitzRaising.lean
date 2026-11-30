import Conjectures.HurwitzNewton

/-! # The conjugated raising operator for a weighted Schur generating series -/

namespace Conjectures.HurwitzCurve
open Finset PowerSeries
noncomputable section
variable {K : Type*} [Field K] [CharZero K]

/-- Diagonal weighting and the change of variables from x to x/h. -/
def wave (q W : ℕ → K) (h : K) : PowerSeries K :=
  mk fun n => W n * h⁻¹ ^ n * coeff n (oneRow q)

/-- On a monomial x^d, multiply by W(d+1)/W(d) and raise the degree by one. -/
def raise (W : ℕ → K) (f : PowerSeries K) : PowerSeries K :=
  mk fun n => match n with
    | 0 => 0
    | d+1 => W (d+1) / W d * coeff d f

lemma iter_coeff (W : ℕ → K) (hw : ∀ n, W n≠0) (f : PowerSeries K) (d j : ℕ) :
    coeff (d+j) ((raise W)^[j] f) = W (d+j) / W d * coeff d f := by
  induction j with
  | zero => simp [hw]
  | succ j ih =>
    rw [Function.iterate_succ_apply']
    change coeff ((d+j)+1) (raise W ((raise W)^[j] f)) = _
    rw [raise,coeff_mk]
    dsimp only
    rw [ih]
    simp only [Nat.add_succ]
    field_simp [hw]

/-- Coefficientwise interpretation of the locally finite sum of powers of the raising operator. -/
def raisedSum (q W : ℕ → K) (h : K) (f : PowerSeries K) : PowerSeries K :=
  mk fun n => ∑ j ∈ range n,
    (h * h⁻¹ ^ (j+1)) * q (j+1) * coeff n ((raise W)^[j+1] f)

/-- Euler differentiation in the variable x, multiplied by h. -/
def hEuler (h : K) (f : PowerSeries K) : PowerSeries K := C h * (X * derivative K f)

lemma hEuler_succ (h : K) (f : PowerSeries K) (n : ℕ) :
    coeff (n+1) (hEuler h f) = h * (((n:K)+1) * coeff (n+1) f) := by
  rw [hEuler, coeff_C_mul, coeff_succ_X_mul,coeff_derivative,mul_comm (coeff _ f)]

theorem annihilator (q W : ℕ → K) (hw : ∀ n, W n≠0) (h : K) :
    hEuler h (wave q W h) = raisedSum q W h (wave q W h) := by
  ext n
  cases n with
  | zero => simp [hEuler, raisedSum,coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    rw [hEuler_succ, raisedSum, coeff_mk]
    calc
      h * (((n:K)+1) * coeff (n+1) (wave q W h)) =
          (h * W (n+1) * h⁻¹^(n+1)) * (((n:K)+1)*coeff (n+1) (oneRow q)) := by
            rw [wave,coeff_mk]; ring
      _ = ∑ j ∈ range (n+1), (h * W (n+1) * h⁻¹^(n+1)) *
            (q (j+1)*coeff (n-j) (oneRow q)) := by rw [newton,Finset.mul_sum]
      _ = _ := by
        apply Finset.sum_congr rfl
        intro j hj
        have hjn : j≤n := by simpa only [mem_range_succ_iff] using hj
        have hd : (n-j)+(j+1)=n+1 := by omega
        have hc := iter_coeff W hw (wave q W h) (n-j) (j+1)
        rw [hd] at hc
        rw [hc,wave,coeff_mk]
        have hp : h⁻¹^(n+1) = h⁻¹^(n-j)*h⁻¹^(j+1) := by rw [←pow_add,hd]
        rw [hp]
        field_simp [hw] <;> ring

end
end Conjectures.HurwitzCurve

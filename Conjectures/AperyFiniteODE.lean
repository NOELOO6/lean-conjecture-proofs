import Conjectures.AperyRecurrence

namespace AperyODE

open Polynomial OMA.S_oeis_a228143

variable {K : Type*} [Field K]

/-- Self-adjoint differential equation at a (translated) root of the cubic. -/
noncomputable def op (b c a : K) (f : Polynomial K) :=
  derivative ((X^3 + C b * X^2 + C c * X) * derivative f) + (X + C a) * f

private noncomputable def theta (f : Polynomial K) := X * derivative f

private theorem theta_coeff (f : Polynomial K) (n : ℕ) :
    (theta f).coeff n = (n : K) * f.coeff n := by
  cases n with
  | zero => simp [theta]
  | succ n =>
    rw [theta, coeff_X_mul, coeff_derivative, Nat.cast_succ, mul_comm]

private theorem euler_form (b c a : K) (f : Polynomial K) :
    X * op b c a f =
      X*(X*(theta (theta f) + 2*theta f + f)) +
      X*(C b*(theta (theta f)+theta f) + C a*f) + C c*theta (theta f) := by
  simp [op, theta, derivative_mul, derivative_add, derivative_pow, Polynomial.C_ofNat]
  ring

theorem op_zero (b c a : K) (f : Polynomial K) :
    (op b c a f).coeff 0 = a*f.coeff 0+c*f.coeff 1 := by
  have eq := congrArg (fun h : Polynomial K => h.coeff 1) (euler_form b c a f)
  simpa [coeff_X_mul, coeff_C_mul, theta_coeff, add_comm, mul_comm] using eq

theorem op_succ (b c a : K) (f : Polynomial K) (k : ℕ) :
    (op b c a f).coeff (k+1) =
      ((k:K)+1)^2*f.coeff k+
      (b*((k:K)+1)*((k:K)+2)+a)*f.coeff (k+1)+
      c*((k:K)+2)^2*f.coeff (k+2) := by
  have eq := congrArg (fun h : Polynomial K => h.coeff (k+1+1)) (euler_form b c a f)
  simp only [coeff_X_mul, coeff_add, coeff_C_mul, theta_coeff,
    two_mul, Nat.cast_add, Nat.cast_one] at eq
  rw [eq]
  ring

/-- The Apéry recurrence remains valid after any change of characteristic. -/
theorem recurrence_cast (N : ℕ) :
    ((N:K)+2)^2*(apery' (N+2) : K) =
    (11*((N:K)+1)*((N:K)+2)+3)*(apery' (N+1) : K) + ((N:K)+1)^2*(apery' N : K) := by
  have nat : (N+2)^2*apery' (N+2) =
      (11*(N+1)*(N+2)+3)*apery' (N+1)+(N+1)^2*apery' N := by
    exact_mod_cast AperyRecurrence.recurrence N
  simpa only [Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, Nat.cast_one] using
    congrArg (fun x : ℕ => (x : K)) nat

/-- The polynomial formed by truncating the signed ordinary generating function. -/
noncomputable def trunc (p : ℕ) : Polynomial K :=
  ∑ j ∈ Finset.range p, monomial j ((-1 : K)^j * (apery' j : K))

theorem trunc_coeff (p j : ℕ) : (trunc (K:=K) p).coeff j =
    if j<p then (-1 : K)^j * (apery' j : K) else 0 := by
  classical
  simp [trunc, finsetSum_coeff, coeff_monomial, Finset.sum_ite_eq', Finset.mem_range]

private theorem signed_interior (k : ℕ) :
    ((k:K)+1)^2*((-1)^k*(apery' k : K))+
    (-11*((k:K)+1)*((k:K)+2)-3)*((-1)^(k+1)*(apery' (k+1) : K))+
    (-1)*((k:K)+2)^2*((-1)^(k+2)*(apery' (k+2) : K)) = 0 := by
  rw [show k+2=(k+1)+1 by omega, pow_succ, pow_succ]
  linear_combination -(-1:K)^k * recurrence_cast (K:=K) k

theorem trunc_solves {p : ℕ} [CharP K p] (hp : 5 < p) : op (-11:K) (-1) (-3) (trunc p) = 0 := by
  classical
  have pzero : (p : K) = 0 := CharP.cast_eq_zero _ _
  have z0 : apery' 0=1 := by decide
  have z1 : apery' 1=3 := by decide
  ext j
  change (op (-11:K) (-1) (-3) (trunc p)).coeff j = 0
  cases j with
  | zero =>
    rw [op_zero]
    simp [trunc_coeff, show 0<p by omega, show 1<p by omega, z0, z1]
  | succ k =>
    rw [op_succ]
    by_cases small : k+2 < p
    · simpa [trunc_coeff, small, show k+1<p by omega, show k<p by omega, sub_eq_add_neg] using
        (signed_interior (K:=K) k)
    · by_cases edge : k+2 = p
      · have zz : (k:K)+2=0 := by exact_mod_cast (show ((k+2 : ℕ) : K)=0 by rw [edge,pzero])
        simpa [trunc_coeff, small, show k+1<p by omega, show k<p by omega, zz, sub_eq_add_neg] using
          (signed_interior (K:=K) k)
      · by_cases endpt : k+1=p
        · have zz : (k:K)+1=0 := by exact_mod_cast (show ((k+1 : ℕ) : K)=0 by rw [endpt,pzero])
          simp [trunc_coeff, small, show ¬k+1<p by omega, zz]
        · simp [trunc_coeff, small, show ¬k+1<p by omega, show ¬k<p by omega]

end AperyODE

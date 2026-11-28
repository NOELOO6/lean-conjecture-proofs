import Conjectures.A387084Parameter
import Mathlib.RingTheory.Derivation.Basic

/-! # Euler derivatives in the rational parameter for A387084 -/

namespace A387084
open PowerSeries
open scoped PowerSeries Polynomial
noncomputable section

abbrev Poly := Polynomial ℚ
abbrev ev := Polynomial.aeval z (R := ℚ)
def Q : Poly := 5*Polynomial.X^4-6*Polynomial.X^2+1
def numerator : Poly := 256*Polynomial.X^8*(Polynomial.X^2-1)
def denominator : Poly := (5*Polynomial.X^2-1)^5
def seed : Poly := 5*Polynomial.X^2-1

theorem param : X*ev denominator = ev numerator := by
  simpa only [ev,denominator,numerator,map_pow,map_sub,map_mul,map_ofNat,map_one,
    Polynomial.aeval_X] using parameter_equation

theorem denom_ne : ev denominator ≠ 0 := by
  intro h
  have v := congrArg (constantCoeff (R := ℚ)) h
  norm_num [ev,denominator,map_ofNat,z_zero] at v

def iter (S : ℚ⟦X⟧) : ℕ → ℚ⟦X⟧
  | 0 => S
  | j+1 => D (iter S j)

theorem coeff_D (S : ℚ⟦X⟧) (n : ℕ) :
    coeff n (D S) = (8*(n:ℚ))*coeff n S := by
  change coeff n (8*(X*(d⁄dX ℚ S))) = _
  rw [← map_ofNat (C (R := ℚ)) 8,coeff_C_mul]
  cases n with
  | zero => simp [coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    rw [← pow_one (X : ℚ⟦X⟧),coeff_X_pow_mul,coeff_derivative]
    push_cast
    ring

theorem coeff_iter (S : ℚ⟦X⟧) (n j : ℕ) :
    coeff n (iter S j) = (8*(n:ℚ))^j * coeff n S := by
  induction j with
  | zero => simp [iter]
  | succ j ih => rw [iter, coeff_D,ih,pow_succ]; ring

/-- The polynomial for a scaled derivative. Weight 0 represents 4B, weight 1 represents 4zA. -/
def step (w : ℕ) (p : Poly) : Poly :=
  Polynomial.X*Q*p.derivative-(w:Poly)*Q*p

theorem increase (W S : ℚ⟦X⟧) (w : ℕ) (p : Poly)
    (hW : D W = W*ev ((w:Poly)*Q)) (hS : W*S=ev p) :
    W*D S = ev (step w p) := by
  have h := congrArg D hS
  rw [Derivation.leibniz,Derivation.map_aeval,smul_eq_mul,smul_eq_mul,hW] at h
  have hz : D z = z*ev Q := by
    simpa only [ev,Q,map_add,map_sub,map_mul,map_pow,map_ofNat,map_one,Polynomial.aeval_X] using velocity
  rw [hz] at h
  simp only [step,map_sub,map_mul,Polynomial.aeval_X] at hW ⊢
  rw [map_mul] at h
  linear_combination h - ev ((w:Poly))*ev Q*hS

def basis (w : ℕ) : ℕ → Poly
  | 0 => seed
  | j+1 => step w (basis w j)

theorem iter_eq (W S : ℚ⟦X⟧) (w : ℕ) (hW : D W = W*ev ((w:Poly)*Q))
    (hs : W*S=ev seed) (j : ℕ) : W*iter S j=ev (basis w j) := by
  induction j with
  | zero => exact hs
  | succ j ih => exact increase W (iter S j) w (basis w j) hW ih

def combine {R : Type*} [Ring R] (v : ℕ → R) (j : ℕ) : List ℤ → R
  | [] => 0
  | c::cs => (c:R)*v j + combine v (j+1) cs

theorem combine_step (W S : ℚ⟦X⟧) (P : ℕ → Poly) (hp : ∀ j, W*iter S j=ev (P j))
    (cs : List ℤ) (j : ℕ) : W*combine (iter S) j cs = ev (combine P j cs) := by
  induction cs generalizing j with
  | nil => simp [combine]
  | cons c cs ih =>
    simp only [combine,map_add,map_mul,map_intCast,mul_add]
    rw [mul_left_comm W, hp, ih]

theorem combine_coeff (S : ℚ⟦X⟧) (n : ℕ) (cs : List ℤ) (j : ℕ) :
    coeff n (combine (iter S) j cs) =
      combine (fun i => (8*(n:ℚ))^i) j cs * coeff n S := by
  induction cs generalizing j with
  | nil => simp [combine]
  | cons c cs ih =>
    simp only [combine,map_add]
    rw [← map_intCast (C (R := ℚ)) c,coeff_C_mul,coeff_iter,ih]
    ring

/-- Replacing X by its rational parametrization after clearing a common denominator. -/
theorem clear_shift (W S : ℚ⟦X⟧) (w k l : ℕ) (cs : List ℤ)
    (hW : D W = W*ev ((w:Poly)*Q)) (hs : W*S=ev seed) :
    (ev denominator)^(k+l)*(W*(X^k*combine (iter S) 0 cs)) =
      ev (numerator^k*denominator^l*combine (basis w) 0 cs) := by
  rw [map_mul,map_mul,map_pow,map_pow,← combine_step W S _ (iter_eq W S w hW hs)]
  have h : X^k * (ev denominator)^k = (ev numerator)^k := by rw [← mul_pow,param]
  rw [← h,pow_add]
  ring


end
end A387084

import Conjectures.A392211Parameter
import Mathlib.RingTheory.Derivation.Basic

/-! # Euler derivatives in the rational parameter for A392211 -/

namespace A392211
open PowerSeries
open scoped PowerSeries Polynomial
noncomputable section

abbrev Poly := Polynomial ℚ
abbrev ev := Polynomial.aeval t (R := ℚ)
private abbrev T : Poly := Polynomial.X
def pd : Poly := 1+T^2
def pv : Poly := 1-15*T^2+4*T^4
def pr : Poly := T*(1-4*T^2)
def pF : Poly := T+T^2

theorem eval_d : ev pd=d := by simp only [ev,pd,T,map_add,map_one,map_pow,Polynomial.aeval_X,d]
theorem eval_v : ev pv=v := by simp only [ev,pv,T,map_add,map_sub,map_mul,map_ofNat,
    map_one,map_pow,Polynomial.aeval_X,v]
theorem eval_r : ev pr=r := by simp only [ev,pr,T,map_mul,map_sub,map_ofNat,map_one,
    map_pow,Polynomial.aeval_X,r]
theorem eval_F : ev pF=d*F := by
  simpa only [ev,pF,T,map_add,map_pow,Polynomial.aeval_X] using F_eq.symm

def iter (S : ℚ⟦X⟧) : ℕ → ℚ⟦X⟧
  | 0 => S
  | i+1 => E (iter S i)

private theorem coeff_E (n : ℕ) (S : ℚ⟦X⟧) : coeff n (E S)=n*coeff n S := by
  change coeff n (X*(d⁄dX ℚ S)) = _
  cases n with
  | zero => simp [coeff_zero_eq_constantCoeff_apply]
  | succ n => rw [← pow_one (X : ℚ⟦X⟧),coeff_X_pow_mul,coeff_derivative]; push_cast; ring

theorem coeff_iter (n j : ℕ) (S : ℚ⟦X⟧) :
    coeff n (iter S j)=(n:ℚ)^j * coeff n S := by
  induction j with
  | zero => simp [iter]
  | succ j ih => rw [iter,coeff_E,ih,pow_succ]; ring

def step (b : ℕ) (P : Poly) : Poly :=
  pr*(P.derivative*pd*pv-P*pd.derivative*pv-(b:Poly)*P*pd*pv.derivative)

def basis : ℕ → Poly
  | 0 => pF
  | j+1 => step (2*j) (basis j)

private theorem weighted_power (b : ℕ) :
    v*E (v^b)=(b:ℚ⟦X⟧)*v^b*E v := by
  cases b with
  | zero => simp only [pow_zero,Derivation.map_one_eq_zero,mul_zero,Nat.cast_zero,zero_mul]
  | succ b =>
    rw [Derivation.leibniz_pow]
    simp only [nsmul_eq_mul,smul_eq_mul,Nat.add_sub_cancel,pow_succ,Nat.cast_succ]
    ring

private theorem increase (S : ℚ⟦X⟧) (b : ℕ) (P : Poly) (hp : d*v^b*S=ev P) :
    d*v^(b+2)*E S=ev (step b P) := by
  have dd : E d=ev pd.derivative*E t := by
    conv_lhs => rw [← eval_d]
    rw [Derivation.map_aeval,smul_eq_mul]
  have dv : E v=ev pv.derivative*E t := by
    conv_lhs => rw [← eval_v]
    rw [Derivation.map_aeval,smul_eq_mul]
  have h := congrArg E hp
  simp only [Derivation.leibniz,Derivation.map_aeval,smul_eq_mul,dd] at h
  have hw := weighted_power b
  rw [dv] at hw
  simp only [step,map_mul,map_sub,map_natCast,eval_d,eval_v,eval_r,pow_add]
  linear_combination v^2*h - S*d*v*hw -
    r*(v*ev pd.derivative+(b:ℚ⟦X⟧)*d*ev pv.derivative)*hp +
    (v*ev P.derivative - S*v^b*(v*ev pd.derivative+(b:ℚ⟦X⟧)*d*ev pv.derivative))*velocity

theorem weighted_iter (j : ℕ) : d*v^(2*j)*iter F j=ev (basis j) := by
  induction j with
  | zero => simpa only [Nat.mul_zero,pow_zero,mul_one,iter,basis] using eval_F.symm
  | succ j ih =>
    rw [Nat.mul_succ]
    exact increase _ _ _ ih

def scaled (j : ℕ) : Poly := pv^(8-2*j)*basis j

theorem fixed_weight (j : ℕ) (hj : j ≤ 4) : (d*v^8)*iter F j=ev (scaled j) := by
  rw [scaled,map_mul,map_pow,eval_v,← weighted_iter j]
  calc
    _ = d*(v^(8-2*j)*v^(2*j))*iter F j := by
      rw [← pow_add,show 8-2*j+2*j=8 by omega]
    _ = _ := by ring

def combine {R : Type*} [Ring R] (f : ℕ → R) (j : ℕ) : List ℤ → R
  | [] => 0
  | c::cs => (c:R)*f j+combine f (j+1) cs

theorem combine_weight (j : ℕ) (cs : List ℤ) (hlen : j+cs.length≤5) :
    (d*v^8)*combine (iter F) j cs=ev (combine scaled j cs) := by
  induction cs generalizing j with
  | nil => simp [combine]
  | cons c cs ih =>
    simp only [List.length_cons] at hlen
    simp only [combine,map_add,map_mul,map_intCast,mul_add]
    rw [mul_left_comm (d*v^8),fixed_weight j (by omega),ih (j+1) (by omega)]

theorem combine_coeff (n j : ℕ) (cs : List ℤ) :
    coeff n (combine (iter F) j cs)=combine (fun i => (n:ℚ)^i) j cs * coeff n F := by
  induction cs generalizing j with
  | nil => simp [combine]
  | cons c cs ih =>
    simp only [combine,map_add]
    rw [← map_intCast (C (R := ℚ)) c,coeff_C_mul,coeff_iter,ih]
    ring

theorem clear_shift (k l : ℕ) (cs : List ℤ) (h : cs.length≤5) :
    (d^2)^(k+l)*((d*v^8)*(X^k*combine (iter F) 0 cs)) =
      ev (pr^k*(pd^2)^l*combine scaled 0 cs) := by
  rw [map_mul,map_mul,map_pow,map_pow,map_pow,eval_d,eval_r,
    ← combine_weight 0 cs (by omega)]
  have hX : X^k*(d^2)^k=r^k := by rw [← mul_pow,parameter_equation]
  rw [← hX,pow_add]
  ring

/-- A constant correction accounts for the low degrees below the recurrence's starting index. -/
theorem clear_corrected (k l : ℕ) (cs : List ℤ) (e : ℤ) (h : cs.length≤5) :
    (d^2)^(k+l)*((d*v^8)*(X^k*(combine (iter F) 0 cs-(e:ℚ⟦X⟧)))) =
      ev (pr^k*(pd^2)^l*(combine scaled 0 cs-(e:Poly)*pd*pv^8)) := by
  have hc := clear_shift k l cs h
  simp only [map_mul,map_pow,map_sub,map_intCast,eval_d,eval_r,eval_v] at hc ⊢
  have hX : X^k*(d^2)^k=r^k := by rw [← mul_pow,parameter_equation]
  rw [pow_add] at hc ⊢
  linear_combination hc - (d^2)^l*(d*v^8)*(e:ℚ⟦X⟧)*hX

end
end A392211

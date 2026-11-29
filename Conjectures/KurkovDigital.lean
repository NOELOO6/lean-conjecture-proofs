import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Combinatorics.Enumerative.Stirling
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Kurkov’s triangular rook identities (A290615)

The binary recurrence proposed by Mikhail Kurkov in 2021 admits a binomial
shift formula. At alternating binary inputs this yields a factorial cube.
Its sums over dyadic intervals admit a Stirling-number convolution.
Peter Taylor proved the parametric cube property in 2021. Max Alekseyev
gave the explicit product, dyadic generating function and rook-count convolution.
Source: https://oeis.org/A290615.
-/

namespace Conjectures.KurkovRooks

open Finset
variable (b : ℕ → ℕ)

def clear (n : ℕ) := n-2^padicValNat 2 n
structure Rules : Prop where
  zero : b 0=1
  one : b 1=1
  odd : ∀ n, 0<n → b (2*n+1)=b (clear n)
  even : ∀ n, 0<n → b (2*n)=b n+b (2*n-2^padicValNat 2 n)

theorem val_odd (u : ℕ) : padicValNat 2 (2*u+1)=0 := padicValNat.eq_zero_of_not_dvd (by omega)
theorem val_shift (d u : ℕ) : padicValNat 2 (2^d*(2*u+1))=d := by
  rw [padicValNat.mul (by positivity) (by omega),padicValNat.prime_pow,val_odd,add_zero]
theorem clear_even (u : ℕ) : clear (2*u)=2*clear u := by
  by_cases h : u=0
  · simp [h,clear]
  · have hv := padicValNat.mul (p:=2) (a:=2) (b:=u) (by decide) h
    have h₁ : padicValNat 2 2=1 := by simpa using padicValNat.prime_pow (p:=2) 1
    simp only [clear,hv,h₁,pow_add,pow_one,Nat.mul_sub]
theorem clear_odd (u : ℕ) : clear (2*u+1)=2*u := by simp [clear,val_odd]
theorem clear_shift (d u : ℕ) : clear (2^d*u)=2^d*clear u := by
  induction d with
  | zero => simp
  | succ d ih => rw [pow_succ',mul_assoc,clear_even,ih,mul_assoc]

/-- An initial packet of d zero bits acts by the binomial transform. -/
theorem shift_rule (R : Rules b) (d u : ℕ) :
    b (2^d*(2*u+1))=∑ i ∈ range (d+1), d.choose i*b (2^i*clear u) := by
  induction d generalizing u with
  | zero =>
    simp only [pow_zero,one_mul,zero_add,sum_range_one,Nat.choose_zero_right]
    by_cases h : u=0
    · simp [h,clear,R.one,R.zero]
    · exact R.odd u (by omega)
  | succ d ih =>
    let q:=2^d*(2*u+1)
    have hq : 0<q := by dsimp [q]; positivity
    have hev : 2*q-2^padicValNat 2 q = 2^d*(2*(2*u)+1) := by
      rw [show padicValNat 2 q=d from val_shift d u]
      dsimp [q]
      have h : 2*(2^d*(2*u+1))=2^d*(2*(2*u)+1)+2^d := by ring
      omega
    rw [pow_succ',mul_assoc,show 2^d*(2*u+1)=q from rfl,R.even q hq,hev]
    dsimp [q]; rw [ih,ih,clear_even]
    let f (i : ℕ) := b (2^i*clear u)
    have hs (i : ℕ) : b (2^i*(2*clear u))=f (i+1) := by dsimp [f]; rw [pow_succ,mul_assoc]
    simp_rw [hs]
    change (∑ i ∈ range (d+1), d.choose i*f i)+(∑ i ∈ range (d+1),d.choose i*f (i+1))=_
    conv_rhs => rw [Finset.sum_range_succ',Nat.choose_zero_right,one_mul]
    simp_rw [Nat.choose_succ_succ,Nat.add_mul,Finset.sum_add_distrib]
    have ht : (∑ i ∈ range (d+1), d.choose (i+1)*f (i+1))+f 0=∑ i ∈ range (d+1), d.choose i*f i := by
      have h:=Finset.sum_range_succ' (fun i => d.choose i*f i) (d+1)
      rw [Finset.sum_range_succ, Nat.choose_eq_zero_of_lt (by omega : d<d+1),zero_mul,add_zero] at h
      simp only [Nat.choose_zero_right,one_mul] at h; omega
    dsimp [f] at *; omega

/-- The number whose n one-bits are separated by single zeroes. -/
def alt : ℕ → ℕ | 0 => 0 | n+1 => 4*alt n+1

theorem alt_pow (n : ℕ) : 3*alt n+1=4^n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [alt,pow_succ,←ih]; ring

theorem alt_step (R : Rules b) (d n : ℕ) : b (2^d*alt (n+2))=
    ∑ i ∈ range (d+1), d.choose i*b (2^(i+3)*alt n) := by
  have he : alt (n+2)=2*(2*alt (n+1))+1 := by rw [alt]; ring
  rw [he,shift_rule b R,clear_even]
  have hh : clear (alt (n+1))=4*alt n := by
    rw [show alt (n+1)=2*(2*alt n)+1 by rw [alt]; ring,clear_odd]; ring
  rw [hh]
  apply sum_congr rfl
  intro i _
  congr 2
  rw [pow_add]; ring

theorem alt_formula (R : Rules b) (n d : ℕ) :
    b (2^d*alt n) = ((n+1)/2).factorial^3*((n+1)/2+1)^d := by
  induction n using Nat.twoStepInduction generalizing d with
  | zero => simp [alt,R.zero]
  | one =>
    have h := shift_rule b R d 0
    simp [alt,clear,R.zero] at h ⊢
    simpa [Nat.sum_range_choose] using h
  | more n ih _ =>
    rw [alt_step b R]
    simp_rw [ih]
    let a:=(n+1)/2+1
    let c:=((n+1)/2).factorial^3
    have hdiv : (n+2+1)/2=(n+1)/2+1 := by omega
    rw [hdiv,Nat.factorial_succ]
    have expand (i : ℕ) : d.choose i*(c*a^(i+3))=(c*a^3)*(a^i*1^(d-i)*d.choose i) := by
      rw [pow_add]; simp; ring
    change (∑ i ∈ range (d+1), d.choose i*(c*a^(i+3)))=_
    simp only [expand,←Finset.mul_sum]
    have ha := add_pow a (1:ℕ) d
    push_cast at ha
    rw [←ha]
    dsimp [a,c]; ring

/-- The second assertion in the registered statement, including n = 0. -/
theorem factorial_cube (R : Rules b) (n : ℕ) :
    b ((4^n-1)/3) = ((n+1)/2).factorial^3 := by
  have h := alt_pow n
  have ha : (4^n-1)/3=alt n := by omega
  simpa [ha] using alt_formula b R n 0

open Finset
open Nat (stirlingSecond)

def conv (t i j : ℕ) := ∑ m ∈ range (t+1), stirlingSecond m i*stirlingSecond (t-m) j

theorem conv_symm (t i j : ℕ) : conv t i j=conv t j i := by
  unfold conv
  have h:=sum_range_reflect (fun m => stirlingSecond m i*stirlingSecond (t-m) j) (t+1)
  rw [←h]
  apply sum_congr rfl
  intro m hm
  have hm' := mem_range.mp hm
  simp only [Nat.add_sub_cancel,show t-(t-m)=m by omega]
  ring

theorem conv_next (t i j : ℕ) :
    conv (t+1) i (j+1)=(j+1)*conv t i (j+1)+conv t i j := by
  unfold conv
  rw [sum_range_succ]
  simp only [Nat.sub_self,Nat.stirlingSecond_zero_succ,mul_zero,add_zero]
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply sum_congr rfl
  intro m hm
  have h:=mem_range.mp hm
  rw [show t+1-m=(t-m)+1 by omega,Nat.stirlingSecond_succ_succ]
  ring

theorem conv_small (t i j : ℕ) (h : t<i+j) : conv t i j=0 := by
  apply sum_eq_zero
  intro m hm
  have he:=mem_range.mp hm
  by_cases ha : m<i
  · rw [Nat.stirlingSecond_eq_zero_of_lt ha,zero_mul]
  · rw [Nat.stirlingSecond_eq_zero_of_lt (show t-m<j by omega),mul_zero]

theorem conv_zero (t j : ℕ) : conv t 0 j=stirlingSecond t j := by
  unfold conv
  rw [Finset.sum_range_succ']
  simp

def P (n j : ℕ) := j.factorial*conv (n+2) j (j+1)
def Q (n j : ℕ) := (j+1).factorial*conv (n+2) (j+1) (j+1)

theorem P_zero (n : ℕ) : P n 0=1 := by simp [P,conv_zero,Nat.stirlingSecond_one_right]
theorem P_succ (n j : ℕ) : P (n+1) (j+1)=(j+2)*P n (j+1)+Q n j := by
  unfold P Q
  rw [show n+1+2=n+2+1 by omega,conv_next]
  ring
theorem Q_succ (n j : ℕ) : Q (n+1) j=(j+1)*(Q n j+P n j) := by
  unfold P Q
  rw [show n+1+2=n+2+1 by omega,conv_next,conv_symm (n+2) (j+1) j,Nat.factorial_succ]
  ring
theorem P_far (n j : ℕ) (h : n<j) : P n j=0 := by
  unfold P; rw [conv_small (n+2) j (j+1) (by omega),mul_zero]
theorem Q_far (n j : ℕ) (h : n<j) : Q n j=0 := by
  unfold Q; rw [conv_small (n+2) (j+1) (j+1) (by omega),mul_zero]
theorem Q_initial : Q 0 0=1 := by decide

open Finset
variable (b : ℕ → ℕ)

def B (n d : ℕ) := ∑ u ∈ range (2^n), b (2^d*u)
def H (n d : ℕ) := ∑ u ∈ range (2^n), b (2^d*clear u)
def mix (f : ℕ → ℕ) (n d : ℕ) := ∑ j ∈ range (n+1), f j*(j+1)^d

private theorem sum_pair (f : ℕ→ℕ) (N : ℕ) :
    ∑ u ∈ range (2*N), f u = (∑ u ∈ range N, f (2*u))+(∑ u ∈ range N,f (2*u+1)) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [show 2*(N+1)=2*N+1+1 by omega,sum_range_succ,sum_range_succ,ih,sum_range_succ (f:=fun u=>f (2*u)),sum_range_succ (f:=fun u=>f (2*u+1))]
    omega

theorem BH_steps (R : Rules b) (n d : ℕ) :
    B b (n+1) d=B b n (d+1)+∑ i ∈ range (d+1), d.choose i*H b n i ∧
    H b (n+1) d=H b n (d+1)+B b n (d+1) := by
  have sh (u : ℕ) : 2^d*(2*u)=2^(d+1)*u := by rw [pow_succ,mul_assoc]
  constructor
  · unfold B H
    rw [pow_succ',sum_pair]
    simp_rw [sh,shift_rule b R,Finset.mul_sum]
    congr 1; rw [Finset.sum_comm]
  · unfold B H
    rw [pow_succ',sum_pair]
    simp_rw [clear_even,clear_odd,sh]

private theorem sum_binomial (d j : ℕ) :
    ∑ i ∈ range (d+1), d.choose i*(j+1)^i = (j+2)^d := by
  simpa [Nat.mul_comm] using (add_pow (j+1) (1:ℕ) d).symm

theorem Qmix (n d : ℕ) :
    mix (Q (n+1)) (n+1) d=mix (Q n) n (d+1)+mix (P n) n (d+1) := by
  unfold mix
  rw [Finset.sum_range_succ]
  have hz : Q (n+1) (n+1)=(n+1+1)*(Q n (n+1)+P n (n+1)) := Q_succ ..
  rw [hz,Q_far _ _ (by omega),P_far _ _ (by omega),add_zero,mul_zero,zero_mul,add_zero,←sum_add_distrib]
  apply sum_congr rfl
  intro j _
  rw [Q_succ,pow_succ]; ring

theorem Pmix (n d : ℕ) :
    mix (P (n+1)) (n+1) d=mix (P n) n (d+1)+∑ i ∈ range (d+1),d.choose i*mix (Q n) n i := by
  have ident : (∑ i ∈ range (d+1),d.choose i*mix (Q n) n i)=∑ j ∈ range (n+1), Q n j*(j+2)^d := by
    unfold mix
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    apply sum_congr rfl
    intro j _
    rw [←sum_binomial,Finset.mul_sum]
    apply sum_congr rfl
    intro i _; ring
  rw [ident]
  unfold mix
  conv_lhs => rw [sum_range_succ']
  simp only [P_zero,zero_add,one_pow,one_mul,P_succ]
  have he (j : ℕ) : ((j+2)*P n (j+1)+Q n j)*(j+1+1)^d=
      P n (j+1)*(j+1+1)^(d+1)+Q n j*(j+2)^d := by rw [pow_succ]; ring
  simp_rw [he,sum_add_distrib]
  have ht:=sum_range_succ' (fun j => P n j*(j+1)^(d+1)) (n+1)
  rw [sum_range_succ,P_far n (n+1) (by omega),zero_mul,add_zero] at ht
  simp only [P_zero,zero_add,one_pow,one_mul] at ht
  omega

theorem spectra (R : Rules b) (n d : ℕ) :
    B b n d=mix (P n) n d ∧ H b n d=mix (Q n) n d := by
  induction n generalizing d with
  | zero => simp [B,H,mix,P_zero,Q_initial,R.zero,clear]
  | succ n ih =>
    obtain ⟨hb,hh⟩ := BH_steps b R n d
    constructor
    · rw [Pmix,hb,(ih (d+1)).1]
      simp_rw [fun i => (ih i).2]
    · rw [Qmix,hh,(ih (d+1)).1,(ih (d+1)).2]

theorem prefix_stirling (R : Rules b) (n : ℕ) :
    (∑ k ∈ range (2^n), b k)=∑ j ∈ range (n+1), j.factorial*conv (n+2) j (j+1) := by
  simpa [B,mix,P] using (spectra b R n 0).1

end Conjectures.KurkovRooks

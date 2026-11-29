import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
namespace Conjectures.KurkovRooks
open Finset
variable (b : ℕ → ℕ)

def clear (n : ℕ) := n-2^padicValNat 2 n
structure Rules : Prop where
  zero : b 0=1
  one : b 1=1
  odd : ∀ n, 0 < n → b (2*n+1)=b (clear n)
  even : ∀ n, 0 < n → b (2*n)=b n+b (2*n-2^padicValNat 2 n)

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
    have hq : 0 < q := by dsimp [q]; positivity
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
      rw [Finset.sum_range_succ, Nat.choose_eq_zero_of_lt (by omega : d < d+1),zero_mul,add_zero] at h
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
end Conjectures.KurkovRooks

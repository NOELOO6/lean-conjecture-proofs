module

public import Conjectures.KurkovBinary

/-! # Binary words with alternating bits and their factorial convolution -/

@[expose] public section
namespace Conjectures.Kurkov
open Finset

def twos : ℕ → ℕ
  | 0 => 0
  | n+1 => node 1 (twos n)
def g (n : ℕ) := val (twos n)
def v : ℕ → ℕ → ℤ
  | 0,a => a
  | n+1,a => (a+1:ℤ)*v n (a+1)+g n-v n 1

theorem pref_zero (a : ℕ) : prefVal a 0=2*a+1 := by
  induction a with
  | zero => simp [prefVal,node,val,b_one]
  | succ a ih => simp [prefix_inc,val,b_zero] at *; linarith

theorem pref_twos (n a : ℕ) :
    prefVal a (twos n)=(a+1:ℤ)*v n (a+1)-a*v n a := by
  induction n generalizing a with
  | zero => simp [twos,pref_zero,v]; ring
  | succ n ih =>
    have telesc (a : ℕ) :
        (∑ j∈range a,prefVal (1+j) (twos n))=(a+1:ℤ)*v n (a+1)-v n 1 := by
      induction a with
      | zero => simp
      | succ a ha =>
        rw [sum_range_succ,ha,ih,show 1+a=a+1 by omega]
        push_cast; ring
    rw [twos,prefix_pair,telesc,ih]
    change g n+_+_=_
    simp only [v,Nat.cast_succ]
    ring

theorem v_one (n : ℕ) : v (n+1) 1=g (n+1)+g n := by
  have h := pref_twos n 1
  change g (n+1)=_ at h
  rw [h,v]
  push_cast; ring

def lag : ℕ → ℤ | 0 => 0 | n+1 => g n
theorem v_recur (n a : ℕ) : v (n+1) a=(a+1:ℤ)*v n (a+1)-lag n := by
  rw [v]
  cases n with
  | zero => simp [g,twos,val,b_zero,v,lag]
  | succ n => rw [v_one,lag]; ring

theorem alt_code (n : ℕ) : (4^(n+1)-1)/3=2*twos n+1 := by
  have h : 3*(2*twos n+1)+1=4^(n+1) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ,←ih,twos,node]; ring
  omega

theorem alt_val (n : ℕ) : val ((4^(n+1)-1)/3)=v n 1 := by
  rw [alt_code]
  cases n with
  | zero => simp [twos,val,b_one,v]
  | succ n =>
    rw [v_one]
    simpa only [prefVal,node,pow_zero,one_mul,g,twos] using prefix_zero_node 1 (twos n)

def rise : ℕ → ℕ → ℤ
  | _,0 => 1
  | a,n+1 => (a+1:ℤ)*rise (a+1) n

theorem rise_fact (a n : ℕ) : (a.factorial:ℤ)*rise a n=(a+n).factorial := by
  induction n generalizing a with
  | zero => simp [rise]
  | succ n ih =>
    rw [rise,←mul_assoc,show a+(n+1)=a+1+n by omega,←ih (a+1),Nat.factorial_succ]
    push_cast; ring

theorem iterate_v (a n : ℕ) :
    v n a+(∑ j∈range n,rise a j*lag (n-(j+1)))=rise a n*(a+n:ℕ) := by
  induction n generalizing a with
  | zero => simp [v,rise]
  | succ n ih =>
    rw [v_recur,sum_range_succ',show rise a (n+1)=(a+1:ℤ)*rise (a+1) n from rfl]
    simp only [rise,Nat.add_zero,mul_assoc,←mul_sum,Nat.succ_sub_succ_eq_sub,one_mul]
    have h := ih (a+1)
    push_cast at *
    linear_combination (a+1:ℤ)*h

def D (n : ℕ) := v n 1
def K (n : ℕ) : ℤ := (n+1).factorial*(n+1:ℤ)
theorem D_conv (n : ℕ) :
    D n+∑ j∈range n,((j+1).factorial:ℤ)*lag (n-(j+1))=K n := by
  have fac (j : ℕ) : rise 1 j=(j+1).factorial := by
    simpa [Nat.add_comm] using rise_fact 1 j
  simpa only [D,K,fac,Nat.cast_succ,Nat.cast_one,Nat.add_comm 1 n,add_comm (1:ℤ)] using iterate_v 1 n

end Conjectures.Kurkov

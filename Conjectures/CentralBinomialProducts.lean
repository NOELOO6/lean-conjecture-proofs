module

public import Mathlib.Data.Nat.Choose.Central
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic

/-! # Cancelling the multiples of p from a central binomial coefficient

Writing the binomial coefficient as a quotient of two products and
separating positions divisible by p gives an exact natural-number
identity with no rational denominators.
-/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset

def rise (a n : ℕ) := ∏ i∈range n,(a+i+1)

def kept (p n t : ℕ) := ∏ i∈range n,if p∣i+1 then 1 else t+i+1
def dropped (p n t : ℕ) := ∏ i∈range n,if p∣i+1 then t+i+1 else 1

theorem rise_pos (a n : ℕ) : 0<rise a n := prod_pos fun _ _ => by omega

theorem fact_rise (a n : ℕ) : a.factorial*rise a n=(a+n).factorial := by
  induction n with
  | zero => simp [rise]
  | succ n ih =>
    rw [rise,prod_range_succ,← rise,← Nat.mul_assoc,ih,← Nat.add_assoc,Nat.factorial_succ,mul_comm]

theorem central_rise (n : ℕ) : n.centralBinom*rise 0 n=rise n n := by
  apply Nat.eq_of_mul_eq_mul_left n.factorial_pos
  have f:=Nat.choose_mul_factorial_mul_factorial (show n≤2*n by omega)
  rw [show 2*n-n=n by omega,show 2*n=n+n by omega] at f
  have g:=fact_rise 0 n
  simp only [Nat.factorial_zero,one_mul,zero_add] at g
  rw [g,fact_rise]
  simp only [Nat.centralBinom,two_mul,Nat.mul_two]
  convert f using 1 <;> ac_rfl

theorem rise_split (p n t : ℕ) : rise t n=kept p n t*dropped p n t := by
  unfold rise kept dropped
  rw [← prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  by_cases h : p ∣ i+1 <;> simp [h]

theorem dropped_block (p n d : ℕ) (hp : 0<p) :
    (∏ j∈range p,if p∣p*n+j+1 then p*d+(p*n+j)+1 else 1)=p*(d+n+1) := by
  obtain ⟨k,rfl⟩:=Nat.exists_eq_succ_of_ne_zero hp.ne'
  rw [prod_range_succ]
  have small : (∏ j∈range k,if k+1 ∣ (k+1)*n+j+1 then (k+1)*d+((k+1)*n+j)+1 else 1)=1 := by
    apply prod_eq_one
    intro j hj
    have jlt:=mem_range.mp hj
    rw [if_neg]
    rw [Nat.add_assoc,Nat.dvd_add_right (dvd_mul_right _ _)]
    exact Nat.not_dvd_of_pos_of_lt (by omega) (by omega)
  rw [small,one_mul,if_pos (show k+1∣(k+1)*n+k+1 from ⟨n+1,by ring⟩)]
  simp only [Nat.succ_eq_add_one]; ring

theorem dropped_eq (p n d : ℕ) (hp : 0<p) : dropped p (p*n) (p*d)=p^n*rise d n := by
  induction n with
  | zero => simp [dropped,rise]
  | succ n ih =>
    rw [Nat.mul_succ,dropped,prod_range_add,← dropped,dropped_block _ _ _ hp,ih,
      show rise d (n+1)=rise d n*(d+n+1) by simp only [rise,prod_range_succ],pow_succ]
    ring

theorem central_cancel (p n : ℕ) (hp : 0<p) :
    (p*n).centralBinom*kept p (p*n) 0=n.centralBinom*kept p (p*n) (p*n) := by
  have f:=central_rise (p*n)
  rw [rise_split p (p*n) 0,rise_split p (p*n) (p*n)] at f
  have d0:=dropped_eq p n 0 hp
  simp only [mul_zero] at d0
  rw [d0,dropped_eq p n n hp,← central_rise] at f
  apply Nat.eq_of_mul_eq_mul_right (Nat.mul_pos (pow_pos hp _) (rise_pos 0 n))
  simpa only [mul_assoc,mul_left_comm,mul_comm] using f

def indices (p n : ℕ) := (Icc 1 n).filter (fun i => ¬p∣i)

theorem kept_indices (p n t : ℕ) : kept p n t=∏ i∈indices p n,(t+i) := by
  unfold indices
  rw [prod_filter]
  have e : Icc 1 n=Ico 1 (n+1) := by ext i; simp
  rw [e,prod_Ico_eq_prod_range]
  simp only [Nat.add_sub_cancel]
  unfold kept
  apply prod_congr rfl
  intro i _
  rw [Nat.add_comm 1 i]
  simp only [Nat.add_assoc,ite_not]

theorem kept_coprime (p n : ℕ) (hp : Nat.Prime p) : p.Coprime (kept p n 0) := by
  rw [kept_indices]
  apply Nat.Coprime.prod_right
  intro i hi
  simpa only [zero_add] using hp.coprime_iff_not_dvd.mpr (mem_filter.mp hi).2

end Conjectures.CatalanDivisibility

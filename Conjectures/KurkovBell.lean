module

public import Conjectures.KurkovDyadic
public import Mathlib.Combinatorics.Enumerative.Bell
public import Mathlib.Data.Nat.Choose.Sum

/-! # Bell polynomial differences solve the two binary-sum recurrences -/

@[expose] public section
namespace Conjectures.Kurkov
open Finset

def T : ℕ → ℕ → ℤ
  | 0,_ => 1
  | n+1,a => a*T n a+T n (a+1)

theorem shift_binomial (n a : ℕ) :
    T n (a+1)=∑ i∈range (n+1),(n.choose i:ℤ)*T (n-i) a := by
  induction n generalizing a with
  | zero => simp [T]
  | succ n ih =>
    rw [Finset.sum_choose_succ_mul (f:=fun _ j => T j a),T,ih a,ih (a+1),mul_sum,←sum_add_distrib,←sum_add_distrib]
    apply sum_congr rfl
    intro i hi
    have h := mem_range.mp hi
    rw [show n+1-i=(n-i)+1 by omega,T]
    push_cast
    ring

theorem T_bell (n : ℕ) : T n 0=(n.bell:ℤ) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => simp [T]
    | succ n =>
      rw [T,shift_binomial,Nat.bell_succ,←Nat.range_succ_eq_Iic]
      push_cast
      simp only [Nat.cast_zero,zero_mul,zero_add]
      apply sum_congr rfl
      intro i _
      rw [ih (n-i) (by omega)]

def U (n a : ℕ) := T (n+1) a-T n a
theorem U_next (n a : ℕ) : U (n+1) a=a*U n a+U n (a+1) := by
  unfold U
  change (a*T (n+1) a+T (n+1) (a+1))-(a*T n a+T n (a+1))=_
  ring

theorem binary_sums (n : ℕ) :
    (∀ a,shifted n a=U n (a+1)-U n a) ∧
    (∀ a,headed n a=(a+1:ℤ)*U n (a+1)-a*U n a) := by
  induction n with
  | zero =>
    constructor <;> intro a <;> simp [shift_initial,head_initial,U,T] <;> ring
  | succ n ih =>
    have telescope (a : ℕ) : (∑ j∈range a,headed n j)=a*U n a := by
      induction a with
      | zero => simp
      | succ a ha => rw [sum_range_succ,ha,ih.2]; push_cast; ring
    constructor
    · intro a
      rw [shift_next,ih.1,ih.2,U_next,U_next]
      push_cast
      ring
    · intro a
      rw [head_next,ih.2,ih.1,ih.2,telescope,U_next,U_next]
      push_cast
      ring

theorem bell_difference (n : ℕ) :
    (∑ k∈range (2^n),val k)=((n+2).bell:ℤ)-2*(n+1).bell+n.bell := by
  have h := (binary_sums n).1 0
  simp only [shifted,pow_zero,one_mul,U] at h
  have z (j : ℕ) : T j 1=T (j+1) 0 := by simp [T]
  rw [z,z,T_bell,T_bell,T_bell] at h
  linarith

end Conjectures.Kurkov

import Mathlib.Combinatorics.Enumerative.Stirling
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
namespace Conjectures.KurkovRooks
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

theorem conv_small (t i j : ℕ) (h : t < i+j) : conv t i j=0 := by
  apply sum_eq_zero
  intro m hm
  have he:=mem_range.mp hm
  by_cases ha : m < i
  · rw [Nat.stirlingSecond_eq_zero_of_lt ha,zero_mul]
  · rw [Nat.stirlingSecond_eq_zero_of_lt (show t-m < j by omega),mul_zero]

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
theorem P_far (n j : ℕ) (h : n < j) : P n j=0 := by
  unfold P; rw [conv_small (n+2) j (j+1) (by omega),mul_zero]
theorem Q_far (n j : ℕ) (h : n < j) : Q n j=0 := by
  unfold Q; rw [conv_small (n+2) (j+1) (j+1) (by omega),mul_zero]
theorem Q_initial : Q 0 0=1 := by decide
end Conjectures.KurkovRooks

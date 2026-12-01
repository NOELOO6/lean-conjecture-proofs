import Mathlib.Data.Nat.Bitwise
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Population count by sixteen bit columns. A lane mask retains one bit per
16-bit word. Reduction modulo 65535 adds the words because 65536 ≡ 1.
For fewer than 65535 words no column sum wraps. -/
namespace FiroozCount
open Finset

def stripes : ℕ → ℕ
  | 0 => 0
  | n+1 => 1+65536*stripes n

theorem stripes_mul (n : ℕ) : 65535 * stripes n + 1 = 65536^n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [stripes,pow_succ,←ih]; omega

def laneMask (n : ℕ) := ((1 <<< (16*n))-1)/65535

theorem laneMask_eq (n : ℕ) : laneMask n = stripes n := by
  unfold laneMask
  rw [Nat.shiftLeft_eq,Nat.one_mul,Nat.pow_mul,show 2^16=65536 by decide,← stripes_mul]
  omega

def laneWord (x n : ℕ) := x &&& stripes n

theorem laneWord_step (x n : ℕ) :
    laneWord x (n+1) = x%2 + 65536*laneWord (x>>>16) n := by
  have split := Nat.mod_add_div (laneWord x (n+1)) (2^16)
  have low : (laneWord x (n+1))%(2^16) = x%2 := by
    rw [laneWord, Nat.and_mod_two_pow,stripes]
    have mask : (1+65536*stripes n)%2^16 = 1 := by omega
    rw [mask,Nat.and_one_is_mod,Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 2^16)]
  have high : (laneWord x (n+1))/(2^16) = laneWord (x>>>16) n := by
    rw [← Nat.shiftRight_eq_div_pow,laneWord,Nat.shiftRight_and_distrib,stripes]
    have shift : (1+65536*stripes n) >>> 16 = stripes n := by
      rw [Nat.shiftRight_eq_div_pow]; omega
    rw [shift]; rfl
  rw [low,high] at split
  exact split.symm

def laneCount (x n : ℕ) := ∑ k ∈ range n, (x.testBit (16*k)).toNat

theorem low_bit (x : ℕ) : (x.testBit 0).toNat = x%2 := by
  rw [Nat.testBit_zero]
  rcases Nat.mod_two_eq_zero_or_one x with h|h <;> simp [h]

theorem laneCount_step (x n : ℕ) : laneCount x (n+1) = x%2 + laneCount (x>>>16) n := by
  rw [laneCount,Finset.sum_range_succ',laneCount]
  simp only [Nat.mul_zero,low_bit,Nat.testBit_shiftRight]
  rw [Nat.add_comm (x%2)]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [Nat.mul_succ,Nat.add_comm]

theorem laneCount_le (x n : ℕ) : laneCount x n ≤ n := by
  induction n generalizing x with
  | zero => simp [laneCount]
  | succ n ih => rw [laneCount_step]; have := ih (x>>>16); omega

theorem lane_mod (x n : ℕ) (bound : n<65535) : (laneWord x n)%65535 = laneCount x n := by
  induction n generalizing x with
  | zero => simp [laneWord,stripes,laneCount]
  | succ n ih =>
    rw [laneWord_step,laneCount_step]
    have eq := ih (x>>>16) (by omega)
    have h := laneCount_le (x>>>16) n
    omega

def ones (x n : ℕ) := ∑ j ∈ range n, (x.testBit j).toNat

def rank16 (x n : ℕ) :=
  let m := laneMask n
  ∑ j ∈ range 16, (((x>>>j) &&& m)%65535)

theorem rank16_spec (x n : ℕ) (bound : n<65535) : rank16 x n = ones x (16*n) := by
  have lane (z : ℕ) : (z &&& stripes n)%65535 = laneCount z n := lane_mod z n bound
  simp only [rank16,laneMask_eq,lane,laneCount,Nat.testBit_shiftRight]
  rw [Finset.sum_comm]
  unfold ones
  clear lane bound
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,Nat.mul_succ,Finset.sum_range_add,ih]
    apply congrArg (_ + ·)
    apply Finset.sum_congr rfl
    intro i _
    rw [Nat.add_comm]

end FiroozCount
#print axioms FiroozCount.rank16_spec

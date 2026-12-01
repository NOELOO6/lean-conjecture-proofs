import SievePattern
open Nat
namespace NoeDyadic.FiniteCheck.Sieve

/-- Select the low bit of each base-65536 digit. -/
def stripe : ℕ → ℕ
  | 0 => 0
  | k+1 => 1 + 65536 * stripe k

def stripeCount (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => (x.testBit 0).toNat + stripeCount (x >>> 16) k

private theorem stripeCount_le (x k : ℕ) : stripeCount x k ≤ k := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    have h := ih (x >>> 16)
    cases e : x.testBit 0 <;> simp [stripeCount,e] <;> omega

theorem stripe_mod (x k : ℕ) (bound : k ≤ 2048) :
    (x &&& stripe k) % 65535 = stripeCount x k := by
  induction k generalizing x with
  | zero => simp [stripe,stripeCount]
  | succ k ih =>
    have ih' := ih (x >>> 16) (by omega)
    have small := stripeCount_le (x >>> 16) k
    have low : (x &&& stripe (k+1)) % 65536 = x % 2 := by
      change (x &&& stripe (k+1)) % (2^16) = _
      rw [Nat.and_mod_two_pow]
      change (x % 65536 &&& ((1 + 65536 * stripe k) % 65536)) = _
      rw [show (1 + 65536 * stripe k)%65536=1 by omega,Nat.and_one_is_mod]
      omega
    have high : (x &&& stripe (k+1)) / 65536 = (x >>> 16) &&& stripe k := by
      change (x &&& stripe (k+1)) / 2^16 = _
      rw [Nat.and_div_two_pow,Nat.shiftRight_eq_div_pow]
      congr 1; change (1+65536*stripe k)/65536 = _; omega
    have frac := Nat.mod_add_div (x &&& stripe (k+1)) 65536
    rw [low,high] at frac
    rw [stripeCount]
    rcases Nat.mod_two_eq_zero_or_one x with h|h <;>
      simp [Nat.testBit_zero,h] <;> omega

def columns (x k : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => columns x k j + stripeCount (x >>> j) k

theorem columnStep (x k j : ℕ) :
    columns x (k+1) j = countBits x j + columns (x >>> 16) k j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    simp only [columns,ih,stripeCount,countBits,Nat.testBit_shiftRight]
    simp only [Nat.add_zero,← Nat.shiftRight_add]
    rw [Nat.add_comm j 16]; omega

theorem columnSum (x k : ℕ) : columns x k 16 = countBits x (16*k) := by
  induction k generalizing x with
  | zero =>
    have h (j : ℕ) : columns x 0 j = 0 := by
      induction j with
      | zero => rfl
      | succ j ih => simp [columns,ih,stripeCount]
    exact h 16
  | succ k ih =>
    rw [columnStep,ih,show 16*(k+1) = 16+16*k by omega,countBits_add]

def maskedColumns (x mask : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => maskedColumns x mask j + ((x >>> j) &&& mask) % 65535

theorem masked_eq (x k j : ℕ) (hk : k≤2048) :
    maskedColumns x (stripe k) j = columns x k j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [maskedColumns,columns,ih,stripe_mod _ _ hk]

theorem lowCount (x len : ℕ) (a : ℕ) :
    countBits (x % 2^len) a = countBits x (min len a) := by
  induction a with
  | zero => simp [countBits]
  | succ k ih =>
    rw [countBits,ih,Nat.testBit_mod_two_pow]
    by_cases h : k<len
    · simp [h, min_eq_right (by omega : k ≤ len),countBits]
    · simp [h,min_eq_left (by omega : len≤k),min_eq_left (by omega : len≤ k+1)]

def columnOnes (x len : ℕ) := maskedColumns (x%2^len) (stripe 128) 16
theorem columnOnes_spec (x len : ℕ) (h : len≤2048) : columnOnes x len = countBits x len := by
  rw [columnOnes,masked_eq _ _ _ (by decide),columnSum,lowCount]
  rw [min_eq_left h]

theorem stripe_closed (k : ℕ) : 65535 * stripe k + 1 = 65536^k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [stripe,pow_succ,← ih]; omega

def wideOnes (x len : ℕ) := maskedColumns (x%2^len) ((65536^2048-1)/65535) 16
theorem wideOnes_spec (x len : ℕ) (h : len≤32768) : wideOnes x len = countBits x len := by
  have eq : (65536^2048-1)/65535 = stripe 2048 := by have := stripe_closed 2048; omega
  rw [wideOnes,eq,masked_eq _ _ _ (by decide),columnSum,lowCount,min_eq_left h]

end NoeDyadic.FiniteCheck.Sieve

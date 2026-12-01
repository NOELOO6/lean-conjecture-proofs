module
public import FactorCapsuleSpec
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Tactic.Ring
@[expose] public section
namespace FiroozCapsule.Packed

def unit64 (n : ℕ) := ((1 <<< (64*n))-1)/18446744073709551615

private def units : ℕ → ℕ
  | 0 => 0
  | n+1 => 1+2^64*units n

private theorem units_sum (n : ℕ) : 18446744073709551615 * units n + 1 = (2^64)^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [units,pow_succ (2^64) n,←ih]
    ring_nf

private theorem unit_eq (n : ℕ) : unit64 n = units n := by
  rw [unit64,Nat.shiftLeft_eq,Nat.one_mul,Nat.pow_mul,←units_sum]
  omega

theorem unit64_zero : unit64 0 = 0 := rfl
theorem unit64_succ (n : ℕ) : unit64 (n+1)=1+2^64*unit64 n := by
  rw [unit_eq,units,unit_eq]

theorem splitMask (x cell rest : ℕ) (bound : cell < 2^64) :
    x &&& (cell+2^64*rest) = ((x%2^64) &&& cell) + 2^64*((x>>>64) &&& rest) := by
  have t := Nat.mod_add_div (x &&& (cell+2^64*rest)) (2^64)
  have low : (cell+2^64*rest)%2^64=cell := by omega
  have hi : (cell+2^64*rest)>>>64=rest := by rw [Nat.shiftRight_eq_div_pow]; omega
  rw [Nat.and_mod_two_pow,low,←Nat.shiftRight_eq_div_pow,Nat.shiftRight_and_distrib,hi] at t
  exact t.symm

def selectBits (n a j : ℕ) := ((a>>>j) &&& unit64 n)

private theorem bits_split (n a j : ℕ) :
    selectBits (n+1) a j = (a>>>j)%2 + 2^64*selectBits n (a>>>64) j := by
  rw [selectBits,unit_eq,units,splitMask _ 1 _ (by decide),Nat.and_one_is_mod,
    Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 2^64)]
  simp only [selectBits,unit_eq,←Nat.shiftRight_add,Nat.add_comm j 64]

def selected (n a b j : ℕ) := b &&& (selectBits n a j * (2^46-1))

private theorem selected_split (n a b j : ℕ) :
    selected (n+1) a b j = (a>>>j)%2*(b%2^46) + 2^64*selected n (a>>>64) (b>>>64) j := by
  have bin := Nat.mod_two_eq_zero_or_one (a>>>j)
  unfold selected
  rw [bits_split, Nat.add_mul, Nat.mul_assoc]
  rcases bin with z|o
  · rw [z,Nat.zero_mul,splitMask _ _ _ (by decide)]
    simp
  · rw [o,Nat.one_mul,splitMask _ _ _ (by decide), Nat.and_two_pow_sub_one_eq_mod]
    rw [Nat.mod_mod_of_dvd _ (by decide : 2^46 ∣ 2^64),Nat.one_mul]

def multiply (n a b : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => multiply n a b j + (selected n a b j <<< j)

theorem product_split (n a b k : ℕ) :
    multiply (n+1) a b k = a%2^k*(b%2^46) + 2^64*multiply n (a>>>64) (b>>>64) k := by
  induction k with
  | zero => simp only [multiply,pow_zero,Nat.mod_one,Nat.zero_mul,Nat.mul_zero,Nat.add_zero]
  | succ k ih =>
    rw [multiply,ih,multiply,selected_split,Nat.shiftLeft_eq,Nat.shiftLeft_eq,
      Nat.mod_pow_succ (x:=a) (b:=2) (k:=k)]
    simp only [Nat.shiftRight_eq_div_pow]
    ring
end FiroozCapsule.Packed
#print axioms FiroozCapsule.Packed.product_split

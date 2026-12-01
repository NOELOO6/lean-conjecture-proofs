import SievePattern
open Nat
namespace NoeDyadic.FiniteCheck
namespace Sieve
private def lookup (x : ℕ) := (95125173855764218123276304889944061997689682402263585766959741291920687686033329201817409157123347502415384089435969498586180241031507595463600295898153685276653211633572815512294064538494957912327413386667662218713394765509704508661031522276467630197481635010039778342554499416459730172574551513689147646224 >>> (4*x)) % 16
private def byteOK (x : ℕ) := decide (lookup x = countBits x 8)
private theorem bytes_verified : rows byteOK 0 256 := by decide +kernel
def octets (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => lookup ((x >>> (8*k))%256) + octets x k

theorem octets_spec (x k : ℕ) : octets x k = countBits x (8*k) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    let y := x >>> (8*k)
    have h := rows_sound bytes_verified (Nat.zero_le (y%256)) (Nat.mod_lt y (by decide : 0<256))
    have q : lookup (y%256) = countBits y 8 := (of_decide_eq_true h).trans (lowByte y)
    rw [octets,ih,Nat.mul_succ,countBits_add, Nat.add_comm]
    exact congrArg (countBits x (8*k) + ·) q

def ones (x len : ℕ) := octets x (len/8) + countBits (x >>> (8*(len/8))) (len%8)
theorem ones_spec (x len : ℕ) : ones x len = countBits x len := by
  rw [ones,octets_spec,← countBits_add]; congr 1; omega


end Sieve
end NoeDyadic.FiniteCheck

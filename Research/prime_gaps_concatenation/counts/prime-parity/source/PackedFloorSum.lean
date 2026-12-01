import PackedDivision
import ParityFold
namespace FiroozCount.PrimeParity
open FiroozCapsule.Packed FiroozCapsule.Packed.Division

def parityChunk (x a k t r : ℕ) :=
  prefixBad (finalBits (2^k) (denominator k a) t x) r % 2

private theorem sum_lows (x a n : ℕ) :
    onesBefore n (fun i=>x/(a+i)%2)%2=(linearSum (fun j=>x/j) a n)%2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [onesBefore_succ,linearSum,Nat.add_mod,ih,Nat.mod_mod]
    exact (Nat.add_mod _ _ _).symm

theorem parity_chunk {x a k t r : ℕ} (width : r ≤ 2^k) (size : r < 18446744073709551615)
    (start : x/2/2^t < a) (fit : a+2^k ≤ 2^62) :
    parityChunk x a k t r=(linearSum (fun j=>x/j) a r)%2 := by
  rw [parityChunk,prefixBad,denominator_value,final_bits_value _ _ _ _
    (fun i _=>Nat.lt_of_lt_of_le start (Nat.le_add_right _ _)) (fun i h=>by omega),take_encode width,
    encode_mod _ _ size, sum_lows]
  · intro j _;exact Nat.le_of_lt_succ (Nat.mod_lt _ (by decide : 0<2))
  · intro j _;exact (Nat.mod_lt _ (by decide : 0<2)).trans (by decide)

end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.parity_chunk

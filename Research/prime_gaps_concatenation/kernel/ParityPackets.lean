import PackedFloorSum
set_option maxRecDepth 8192
namespace FiroozCount.PrimeParity

def tileParity (x a n : ℕ) :=
  if n ≤ 12 then divWord x a n % 2 else
    parityChunk x a (min 15 (n.log2+1)) (x.log2+1) n

theorem tile_value {x a n : ℕ} (pos : 0 < a) (width : n ≤ 32768)
    (room : a+32768 ≤ 2^62) : tileParity x a n=linearSum (fun j=>x/j) a n % 2 := by
  rw [tileParity];split
  · rw [div_word_value]
  · have fit : 2^min 15 (n.log2+1) ≤ 32768 :=
      Nat.pow_le_pow_right (by decide : 0<2) (min_le_left _ _)
    apply parity_chunk
    · by_cases lo : 15 ≤ n.log2+1
      · rw [min_eq_left lo, show (2:ℕ)^15=32768 by decide];exact width
      · rw [min_eq_right (by omega)];exact Nat.le_of_lt Nat.lt_log2_self
    · omega
    · rw [Nat.div_eq_of_lt ((Nat.div_le_self x 2).trans_lt Nat.lt_log2_self)];exact pos
    · omega

def fullTiles (x a : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => fullTiles x a k + tileParity x (a+32768*k) 32768

private theorem full_value {x a k : ℕ} (pos : 0<a) (room : a+32768*k ≤ 2^62) :
    fullTiles x a k%2=linearSum (fun j=>x/j) a (32768*k)%2 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Nat.mul_succ] at room
    have old := ih (by omega)
    have last := tile_value (x:=x) (a:=a+32768*k) (n:=32768) (Nat.lt_of_lt_of_le pos (Nat.le_add_right _ _)) le_rfl ((Nat.add_assoc ..).le.trans room)
    have join (u v w z : ℕ) (l : u%2=v%2) (r : w=z%2) :
        (u+w)%2=(v+z)%2 := by omega
    rw [fullTiles,Nat.mul_succ,linear_add]
    exact join _ _ _ _ old last

def packedSum (x a n : ℕ) :=
  (fullTiles x a (n/32768)+tileParity x (a+32768*(n/32768)) (n%32768))%2

theorem packed_sum_value {x a n : ℕ} (pos : 0<a) (room : a+n+32768 ≤ 2^62) :
    packedSum x a n=linearSum (fun j=>x/j) a n % 2 := by
  have split:=Nat.div_add_mod n 32768
  rw [packedSum,Nat.add_mod,full_value pos (by omega),tile_value (by omega) (by omega) (by omega),
    Nat.mod_mod,←Nat.add_mod,←linear_add,split]

def halfParity (q : ℕ) := packedSum q 1 q.sqrt

theorem half_value (q : ℕ) (room : 1+q.sqrt+32768 ≤ 2^62) :
    halfParity q=halfDivisor q%2 := by
  rw [halfParity,packed_sum_value (by decide) room,halfDivisor,start_at_one]

end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.half_value

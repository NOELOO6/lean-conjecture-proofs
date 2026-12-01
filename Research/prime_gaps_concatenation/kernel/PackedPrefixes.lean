import FlatRank

namespace FiroozCount

/-- Add one bit from each column, independently in every sixteen-bit lane. -/
def columns (x mask : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => columns x mask j + ((x >>> j) &&& mask)

theorem column_lanes (x n j : ℕ) :
    columns x (stripes (n+1)) j =
      ones x j + 65536*columns (x>>>16) (stripes n) j := by
  induction j with
  | zero => simp [columns,ones]
  | succ j ih =>
    rw [columns,ih,columns]
    have w := laneWord_step (x>>>j) n
    change ((x>>>j) &&& stripes (n+1)) = _ at w
    rw [←low_bit,Nat.testBit_shiftRight,Nat.add_zero] at w
    have swap : (x>>>j)>>>16=(x>>>16)>>>j := by
      rw [←Nat.shiftRight_add,←Nat.shiftRight_add,Nat.add_comm]
    simp only [laneWord,swap] at w
    rw [w]
    simp only [ones,Finset.sum_range_succ]
    ring

theorem ones_le_width (x k : ℕ) : ones x k≤k := by
  unfold ones
  exact (Finset.sum_le_sum (g:=fun _ => 1) (fun i _ => by cases x.testBit i <;> decide)).trans_eq (by simp)

theorem stripes_last (n : ℕ) : stripes (n+1)=stripes n+65536^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    conv_lhs => rw [stripes,ih]
    conv_rhs => rw [stripes,pow_succ]
    ring

def digit16 (v j : ℕ) := (v/65536^j)%65536

theorem digit16_low {j k : ℕ} (h : j<k) (v t : ℕ) :
    digit16 (v+t*65536^k) j=digit16 v j := by
  obtain ⟨r,er⟩:=Nat.exists_eq_add_of_le (Nat.succ_le_of_lt h)
  rw [er,pow_add,pow_succ]
  unfold digit16
  have move : t*(65536^j*65536*65536^r)=(t*65536^r*65536)*65536^j := by ring
  rw [move,Nat.add_mul_div_right _ _ (by positivity),Nat.add_mul_mod_self_right]

theorem digit16_next (b v j : ℕ) (small : b<65536) :
    digit16 (b+65536*v) (j+1)=digit16 v j := by
  unfold digit16
  rw [pow_succ',←Nat.div_div_eq_div_mul,Nat.add_mul_div_left _ _ (by decide),
    Nat.div_eq_of_lt small,Nat.zero_add]

def packedWords (x base n : ℕ) :=
  (base+65536*columns x (laneMask n) 16)*laneMask (n+1)

theorem packed_step (x b n : ℕ) :
    packedWords x b (n+1)=b+65536*(packedWords (x>>>16) (b+ones x 16) n+
      columns x (stripes (n+1)) 16*65536^(n+1)) := by
  unfold packedWords
  simp only [laneMask_eq]
  let c:=columns x (stripes (n+1)) 16
  change (b+65536*c)*stripes (n+2)=b+65536*((b+ones x 16+
    65536*columns (x>>>16) (stripes n) 16)*stripes (n+1)+c*65536^(n+1))
  have eq : b+ones x 16+65536*columns (x>>>16) (stripes n) 16=b+c := by
    rw [Nat.add_assoc,←column_lanes]
  rw [eq,Nat.add_mul]
  conv_lhs => lhs;rw [stripes]
  conv_lhs => rhs;rw [stripes_last]
  ring

theorem packed_word_spec (x b n j : ℕ) (fit : j≤n) (bound : b+16*n<65536) :
    digit16 (packedWords x b n) j=b+ones x (16*j) := by
  induction j generalizing x b n with
  | zero =>
    unfold digit16 packedWords
    rw [laneMask_eq (n+1),show stripes (n+1)=1+65536*stripes n by rfl]
    simp only [pow_zero,Nat.div_one,Nat.mul_zero,ones,Finset.sum_range_zero,Nat.add_zero]
    rw [Nat.mul_add,Nat.mul_one,show (b+65536*columns x (laneMask n) 16)*(65536*stripes n)=
      ((b+65536*columns x (laneMask n) 16)*stripes n)*65536 by ring,
      Nat.add_mul_mod_self_right,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by omega)]
  | succ j ih =>
    cases n with
    | zero => omega
    | succ n =>
      have cap:=ones_le_width x 16
      rw [packed_step,digit16_next _ _ _ (by omega),digit16_low (by omega),
        ih _ _ _ (by omega) (by omega),show 16*(j+1)=16+16*j by omega,
        ones_add x 16 (16*j),Nat.add_assoc]

/-- At most two byte lookups supplement the prefix of complete words. -/
def tail16 (x r : ℕ) := if r≤8 then byteRank x r else byteRank x 8+byteRank (x>>>8) (r-8)

theorem tail16_spec (x r : ℕ) (h : r≤16) : tail16 x r=ones x r := by
  unfold tail16;split
  · rename_i le;rw [byteRank_spec _ _ le,rankPrefix_spec _ _ (by omega)]
  · rw [byteRank_spec _ _ le_rfl,byteRank_spec _ _ (by omega),rankPrefix_spec _ _ (by decide),
      rankPrefix_spec _ _ (by omega),←ones_add, Nat.add_sub_of_le (by omega)]

def packedQuery (bits pref k : ℕ) := digit16 pref (k/16)+tail16 (bits>>>(16*(k/16))) (k%16)

theorem packedQuery_spec {bits pref n k : ℕ} (tab : pref=packedWords bits 0 n)
    (bound : 16*n<65536) (fits : k≤16*n) : packedQuery bits pref k=ones bits k := by
  unfold packedQuery
  rw [tab,packed_word_spec _ _ _ _ (by omega) (by omega),tail16_spec _ _ (by omega),
    Nat.zero_add,←ones_add,Nat.div_add_mod]

end FiroozCount
#print axioms FiroozCount.packedQuery_spec

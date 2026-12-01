import BigBuffers
set_option maxHeartbeats 4000000
namespace FiroozCount

/-- Prefix population counts for any fragment of one byte. -/
def byteTable : ℕ := eval% (List.range 256).foldr (fun b t => rankPrefix b 8 + 16*t) 0

def byteWeight (b : ℕ) := (byteTable >>> (4*b)) % 16

theorem byte_table : ∀ b : Fin 256, byteWeight b=rankPrefix b 8 := by decide +kernel

theorem byte_eq (x : ℕ) : byteWeight (x%256)=rankPrefix x 8 := by
  have eq := byte_table ⟨x%256,Nat.mod_lt _ (by decide)⟩
  change byteWeight (x%256)=rankPrefix (x%256) 8 at eq
  simpa only [rankPrefix,show (2:ℕ)^8=256 by decide,Nat.mod_mod] using eq

theorem rank_mod_prefix (x k w : ℕ) (h : k≤w) (bounded : w≤524288) : rankPrefix (x%(2^k)) w = rankPrefix x k := by
  rw [rankPrefix_spec _ _ bounded,rankPrefix_spec _ _ (h.trans bounded)]
  unfold ones
  conv_lhs => rw [←Nat.add_sub_of_le h,Finset.sum_range_add]
  simp only [Nat.testBit_mod_two_pow]
  have low := Finset.sum_congr (s₁:=Finset.range k) (s₂:=Finset.range k) rfl
    (f:=fun i => (decide (i<k) && x.testBit i).toNat)
    (g:=fun i => (x.testBit i).toNat) (fun i hi => by simp [Finset.mem_range.mp hi])
  simp [low]

def byteRank (x n : ℕ) := byteWeight (x%2^n)

theorem byteRank_spec (x n : ℕ) (h : n≤8) : byteRank x n=rankPrefix x n := by
  have fit : x%2^n<256 := lt_of_lt_of_le (Nat.mod_lt _ (Nat.two_pow_pos _))
    (show 2^n≤2^8 from Nat.pow_le_pow_right (by decide) h)
  unfold byteRank
  rw [←Nat.mod_eq_of_lt fit,byte_eq,rank_mod_prefix x n 8 h (by decide)]

/-- Word j stores the count preceding byte j, in little endian order. -/
def buildPrefixes : ℕ→ℕ→ℕ→ℕ
  | 0,_,base => base
  | k+1,bits,base => base + (buildPrefixes k (bits>>>8) (base+byteRank bits 8) <<< 32)

def bytePrefixes (bits base n : ℕ) := buildPrefixes n bits base

theorem bytePrefixes_succ (bits base n : ℕ) :
    bytePrefixes bits base (n+1) = base + (bytePrefixes (bits>>>8) (base+byteRank bits 8) n <<< 32) := rfl

def entry (v j : ℕ) := (v >>> (32*j)) % 2^32

theorem entry_zero (bits base k : ℕ) (small : base<2^32) :
    entry (bytePrefixes bits base k) 0 = base := by
  cases k with
  | zero =>
    change (base >>> 0) % 2^32 = base
    rw [Nat.shiftRight_zero]
    exact Nat.mod_eq_of_lt small
  | succ k =>
    have zero_entry (x : ℕ) : entry (base+(x<<<32)) 0 = base := by
      unfold entry; rw [Nat.mul_zero,Nat.shiftRight_zero,Nat.shiftLeft_eq,Nat.add_mul_mod_self_right]
      exact Nat.mod_eq_of_lt small
    rw [bytePrefixes_succ]
    apply zero_entry

theorem entry_succ (head tail j : ℕ) (small : head<2^32) :
    entry (head+(tail<<<32)) (j+1) = entry tail j := by
  rw [entry,entry,show 32*(j+1)=32+32*j by omega,Nat.shiftRight_add]
  have peel : (head+(tail<<<32))>>>32 = tail := by
    rw [Nat.shiftRight_eq_div_pow,Nat.shiftLeft_eq,Nat.add_mul_div_right _ _ (by decide),
      Nat.div_eq_of_lt small,Nat.zero_add]
  rw [peel]

theorem byteRank_le (x : ℕ) : byteRank x 8 ≤ 8 := by
  rw [byteRank_spec _ _ le_rfl,rankPrefix_spec _ _ (by decide)]
  unfold ones
  exact (Finset.sum_le_sum (g:=fun _ => 1) (fun i _ => by cases x.testBit i <;> decide)).trans_eq (by simp)

theorem ones_add (bits left right : ℕ) :
    ones bits (left+right) = ones bits left + ones (bits>>>left) right := by
  simp only [ones,Finset.sum_range_add,Nat.testBit_shiftRight]

theorem local_prefix (bits base n j r : ℕ) (fits : j≤n) (small : base+8*n<2^32) (rem : r≤8) :
    entry (bytePrefixes bits base n) j + byteRank (bits >>> (8*j)) r =
      base + ones bits (8*j+r) := by
  induction j generalizing bits base n with
  | zero =>
    rw [entry_zero _ _ _ (by omega),Nat.mul_zero,Nat.shiftRight_zero,Nat.zero_add,
      byteRank_spec _ _ rem,rankPrefix_spec _ _ (by omega)]
  | succ j ih =>
    cases n with
    | zero => omega
    | succ n =>
      have cap := byteRank_le bits
      have valid : base+byteRank bits 8+8*n<2^32 := by omega
      have step := ih (bits>>>8) (base+byteRank bits 8) n (by omega) valid
      rw [bytePrefixes_succ,entry_succ _ _ _ (by omega),show 8*(j+1)=8+8*j by omega,
        Nat.shiftRight_add,step,show 8+8*j+r=8+(8*j+r) by omega,ones_add bits 8 (8*j+r)]
      rw [byteRank_spec _ _ le_rfl,rankPrefix_spec _ _ (by decide),Nat.add_assoc]

def flatQuery (bits pref n : ℕ) :=
  entry pref (n/8) + byteRank (bits >>> (8*(n/8))) (n%8)

theorem flatQuery_spec {bits pref bytes : ℕ} (h : pref=bytePrefixes bits 0 bytes)
    (bound : 8*bytes<2^32) (n : ℕ) (fit : n≤8*bytes) :
    flatQuery bits pref n = ones bits n := by
  have e := local_prefix bits 0 bytes (n/8) (n%8) (by omega) (by omega) (by omega)
  simpa only [h,flatQuery,Nat.div_add_mod,Nat.zero_add] using e

end FiroozCount
#print axioms FiroozCount.flatQuery_spec

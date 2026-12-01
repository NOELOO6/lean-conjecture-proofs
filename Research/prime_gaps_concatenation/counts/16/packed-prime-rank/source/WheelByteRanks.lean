import WheelChain
import DagPackets

namespace FiroozCount.Wheel30

/-- One record contains the eight possible wheel primes and their preceding count. -/
def byteRecords : ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, _, _ => true
  | n+1, mask, start, data =>
    let byte := mask % 256
    decide (data % 2^40 = 256*start + byte) &&
      byteRecords n (mask >>> 8) (start + byteWeight byte) (data >>> 40)

def byteValue (data j k : ℕ) :=
  let r := (data >>> (40*j)) % 2^40
  r/256 + byteRank (r%256) k

private theorem weight_count (x : ℕ) : byteWeight (x%256)=ones x 8 := by
  rw [byte_eq,rankPrefix_spec _ _ (by decide)]

private theorem byte_only (x k : ℕ) (h : k≤8) : byteRank (x%256) k=ones x k := by
  rw [byteRank_spec _ _ h,rankPrefix_spec _ _ (by omega)]
  unfold ones
  apply Finset.sum_congr rfl
  intro i hi
  have t := Finset.mem_range.mp hi
  rw [show (256:ℕ)=2^8 by decide,Nat.testBit_mod_two_pow,decide_eq_true (by omega : i<8),Bool.true_and]

private theorem byteValue_succ (data i k : ℕ) : byteValue data (i+1) k=byteValue (data>>>40) i k := by
  unfold byteValue
  rw [←Nat.shiftRight_add,show 40*(i+1)=40+40*i by omega]

/-- Check each record once. Every subsequent quotient lookup needs one packed field. -/
theorem byte_records_ok {n mask start data : ℕ} (ok : byteRecords n mask start data=true)
    (j : ℕ) (hj : j<n) (k : ℕ) (hk : k≤8) : byteValue data j k=start+ones mask (8*j+k) := by
  induction n generalizing mask start data j with
  | zero => omega
  | succ n ih =>
    simp only [byteRecords,Bool.and_eq_true,decide_eq_true_eq] at ok
    cases j with
    | zero =>
      have lo : mask%256<256 := Nat.mod_lt _ (by decide)
      simp only [byteValue,Nat.mul_zero,Nat.shiftRight_zero,ok.1,Nat.zero_add]
      rw [Nat.mul_add_div (by decide : 0<256),Nat.div_eq_of_lt lo,Nat.add_zero,
        Nat.mul_add_mod,Nat.mod_mod,byte_only _ _ hk]
    | succ i =>
      rw [byteValue_succ,ih ok.2 i (by omega),weight_count,Nat.add_assoc,
        show 8*(i+1)+k=8+(8*i+k) by omega,ones_add mask 8 (8*i+k)]

private theorem slot_count_bits {bits base length : ℕ}
    (valid : ∀ i<length,bits.testBit i=true ↔ SlotsPrime (base+i)) (k : ℕ) (hk : k≤length) :
    Nat.count SlotsPrime (base+k)=Nat.count SlotsPrime base+ones bits k := by
  induction k with
  | zero => simp [ones]
  | succ k ih =>
    rw [←Nat.add_assoc,Nat.count_succ,ih (by omega)]
    simp only [ones,Finset.sum_range_succ]
    have hb:=valid k (by omega)
    cases h : bits.testBit k with
    | false => simp [if_neg (fun p=>by simpa [h] using hb.mpr p)]
    | true => simp [if_pos (hb.mp h),Nat.add_assoc]

/-- Relate checked bytes to the actual wheel-prime count throughout one page. -/
theorem byte_page_rank {data mask n base start : ℕ}
    (ok : byteRecords n mask start data=true)
    (bits : ∀ i<8*n, mask.testBit i=true ↔ SlotsPrime (base+i))
    (edge : start=Nat.count SlotsPrime base) (j : ℕ) (hj : j<n) (k : ℕ) (hk : k≤8) :
    byteValue data j k=Nat.count SlotsPrime (base+8*j+k) := by
  rw [byte_records_ok ok j hj k hk,edge,Nat.add_assoc,slot_count_bits bits _ (by omega)]

/-- The prime count immediately before a block of thirty fixes its starting count. -/
theorem byte_edge {j a : ℕ} (hj : 0<j) (h : (30*j-1).primeCounting=3+a) :
    a=Nat.count SlotsPrime (8*j) := by
  change Nat.count Nat.Prime (30*j-1+1)=3+a at h
  rw [Nat.sub_add_cancel (by omega),split_count] at h
  have t : smallCount (30*j)=3 := by simp [smallCount,show 5<30*j by omega,show 3<30*j by omega,show 2<30*j by omega]
  have sl : slot (30*j)=8*j := by simp [slot,before]
  rw [t,sl] at h
  exact Nat.add_left_cancel h.symm

def bytePrimeCount (word : ℕ→ℕ) (size n : ℕ) :=
  let b := (n+1)/30
  smallCount (n+1)+byteValue (word (b/size)) (b%size) (before ((n+1)%30))

theorem byte_rank_at {data n size b : ℕ} (nz : 0<size) (page : (n+1)/30/size=b)
    (ranks : ∀ j<size,∀ k≤8,byteValue data j k=Nat.count SlotsPrime (8*(b*size)+8*j+k)) :
    smallCount (n+1)+byteValue data ((n+1)/30%size) (before ((n+1)%30))=n.primeCounting := by
  have bnd := (table ⟨(n+1)%30,Nat.mod_lt _ (by decide)⟩).1
  rw [ranks _ (Nat.mod_lt _ nz) _ (by exact bnd.le),←page]
  have div : ((n+1)/30/size)*size+((n+1)/30%size)=(n+1)/30 := by
    rw [Nat.mul_comm, Nat.div_add_mod]
  change _=Nat.count Nat.Prime (n+1)
  rw [split_count,slot,←Nat.mul_add,div]
  rfl

def PageRanks (word : ℕ→ℕ) (size p : ℕ) : Prop :=
  ∀ j<size,∀ k≤8,byteValue (word p) j k=Nat.count SlotsPrime (8*(p*size)+8*j+k)

theorem page_join {P : ℕ→Prop} {a b c : ℕ} (left : ∀ j,a≤j → j<b → P j)
    (right : ∀ j,b≤j → j<c → P j) : ∀ j,a≤j → j<c → P j := by
  intro j lo hi
  by_cases low : j<b
  · exact left j lo low
  · exact right j (by omega) hi

theorem byte_rank_oracle {word : ℕ→ℕ} {size pages : ℕ} (nz : 0<size)
    (ranks : ∀ p,0≤p → p<pages → PageRanks word size p) (n : ℕ) (bound : (n+1)/30/size<pages) :
    bytePrimeCount word size n=n.primeCounting :=
  byte_rank_at nz rfl (ranks _ (Nat.zero_le _) bound)

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.byte_page_rank

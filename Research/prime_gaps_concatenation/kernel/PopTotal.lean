import ByteStages
namespace FiroozCount

theorem shortStages_count (x : ℕ) : shortStages (x%65536)=ones x 16 := by
  let a:=x%256
  let b:=(x>>>8)%256
  have split : x%65536=a+256*b := by dsimp [a,b];rw [Nat.shiftRight_eq_div_pow];omega
  have h:=two_bytes ⟨a,Nat.mod_lt _ (by decide)⟩ ⟨b,Nat.mod_lt _ (by decide)⟩
  change shortStages (a+256*b)=byteWeight (x%256)+byteWeight ((x>>>8)%256) at h
  rw [split,h,byte_eq,byte_eq,rankPrefix_spec _ _ (by decide),rankPrefix_spec _ _ (by decide)]
  exact (ones_add x 8 8).symm

theorem column_total (x n : ℕ) (bound : 16*n<65535) : (stages n x)%65535=ones x (16*n) := by
  induction n generalizing x with
  | zero => simp [stages,cellMask,laneMask,bitStage,ones]
  | succ n ih =>
    rw [stages_split,shortStages_count,show 16*(n+1)=16+16*n by omega,ones_add]
    have cmp : (ones x 16+(stages n (x>>>16))%65535)<65535 := by
      rw [ih _ (by omega)]
      have l:=ones_le_width x 16;have r:=ones_le_width (x>>>16) (16*n);omega
    have e : (ones x 16+65536*stages n (x>>>16))%65535 =
        (ones x 16+(stages n (x>>>16))%65535)%65535 := by omega
    rw [e,Nat.mod_eq_of_lt cmp,ih _ (by omega)]

def popWords (x words : ℕ) := (stages words x)%65535

theorem pop_prefix {n k : ℕ} (width : 16*n<65535) (fit : k≤16*n) (x : ℕ) :
    popWords (x%2^k) n=ones x k := by
  rw [popWords,column_total _ _ width]
  have e : 16*n=k+(16*n-k):=by omega
  rw [e,ones_cut]

end FiroozCount
#print axioms FiroozCount.pop_prefix

import CensusFactors
import WheelChain
namespace FiroozCount.Wheel30

theorem slot_aligned (start : ℕ) : slot (30*start)=8*start := by
  simp [slot, before]

/-- At each wheel position, the supplied mask is an upper bound on the indicator of primality. -/
def censusTile {lanes start mask packed before after : ℕ}
    (big : 0<start) (bound : 16*lanes<65536)
    (prefixes : packed=packedWords mask 0 lanes)
    (last : before+packedQuery mask packed (16*lanes)=after)
    (cover : ∀ i<16*lanes,(value (8*start+i)).Prime → mask.testBit i=true) :
    PrimeCensus (30*start) (30*(start+2*lanes)) before after where
  rank n := before+packedQuery mask packed (slot n-8*start)
  candidate n := decide (n.Coprime 30) && mask.testBit (slot n-8*start)
  start := by rw [slot_aligned,Nat.sub_self,packedQuery_spec prefixes bound (by omega)];simp [ones]
  stop := by
    rw [slot_aligned,show 8*(start+2*lanes)-8*start=16*lanes by omega]
    exact last
  step n low high := by
    have lowSlot := slot_mono low
    have top := slot_mono (Nat.succ_le_of_lt high)
    rw [slot_aligned] at lowSlot top
    change slot (n+1) ≤ 8*(start+2*lanes) at top
    have room : slot n ≤ slot (n+1) := slot_mono (Nat.le_succ n)
    rw [packedQuery_spec prefixes bound (by omega),packedQuery_spec prefixes bound (by omega),slot_succ]
    by_cases cop : n.Coprime 30
    · change _ = before+ones mask (slot n-8*start)+(decide (n.Coprime 30) && mask.testBit (slot n-8*start)).toNat
      rw [if_pos cop,show decide (n.Coprime 30)=true from decide_eq_true cop,Bool.true_and]
      rw [show slot n+1-8*start=(slot n-8*start)+1 by omega,ones,Finset.sum_range_succ]
      simp only [ones,Nat.add_assoc]
    · rw [if_neg cop,show decide (n.Coprime 30)=false from decide_eq_false cop];simp
  includes n low high hp := by
    have cop := large_coprime hp (by omega)
    change (decide (n.Coprime 30) && mask.testBit (slot n-8*start))=true
    rw [show decide (n.Coprime 30)=true from decide_eq_true cop,Bool.true_and]
    have lower := slot_mono low
    have upper := slot_mono (Nat.succ_le_of_lt high)
    rw [slot_aligned] at lower upper
    change slot (n+1) ≤ 8*(start+2*lanes) at upper
    rw [slot_succ,if_pos cop] at upper
    apply cover _ (by omega)
    rw [Nat.add_sub_of_le lower,value_slot n cop]
    exact hp

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.censusTile

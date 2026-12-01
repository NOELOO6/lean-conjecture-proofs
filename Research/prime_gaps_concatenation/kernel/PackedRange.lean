import PackedPrefixes
import RangeOracle
namespace FiroozCount

def packedRange {base lanes mask table before after : ℕ}
    (bits : ∀ i<16*lanes, mask.testBit i ↔ (base+i).Prime)
    (cert : table=packedWords mask 0 lanes) (bound : 16*lanes<65536)
    (last : before+packedQuery mask table (16*lanes)=after) :
    CountRange base (base+16*lanes) before after where
  rank n := before+packedQuery mask table (n-base)
  primeAt n := mask.testBit (n-base)
  sound start n lower upper := by
    have e : base+(n-base)=n := by omega
    have h := single_bits_rank bits (n-base) (by omega)
    rw [e,start,←packedQuery_spec cert bound (by omega : n-base≤16*lanes)] at h
    exact h.symm
  end_count start := by
    have h := single_bits_rank bits (16*lanes) le_rfl
    rw [start,←packedQuery_spec cert bound le_rfl,last] at h
    exact h
  bit_ok n lower upper := by
    have h := bits (n-base) (by omega)
    rw [Nat.add_sub_of_le lower] at h
    exact Bool.eq_iff_iff.mpr (by simpa only [decide_eq_true_eq] using h)

end FiroozCount
#print axioms FiroozCount.packedRange

import BigBuffers
namespace FiroozCount

structure PrimeFlags (lo hi : ℕ) where
  test : ℕ→Bool
  correct : ∀ t,lo≤t → t<hi → test t=decide t.Prime

def flagsBlock {w y base bits : ℕ} {ps : List ℕ}
    (plist : ps=fastList y) (checked : primeBits w base (ps.map (rowOf w)) (flags ps)=bits)
    (low : 7≤y) (safe : base+w≤(y+1)^2) : PrimeFlags base (base+w) where
  test t := bits.testBit (t-base)
  correct t l u := by
    have eq : base+(t-base)=t:=by omega
    have h:=buffer_bits (base:=base) (w:=w) (j:=t-base) plist checked low (by omega) (by omega)
    rw [eq] at h
    exact Bool.eq_iff_iff.mpr (by simpa only [decide_eq_true_eq] using h)

def joinFlags {lo mid hi : ℕ} (a : PrimeFlags lo mid) (b : PrimeFlags mid hi) : PrimeFlags lo hi where
  test n := if n<mid then a.test n else b.test n
  correct n low high := by
    split
    · exact a.correct n low (by assumption)
    · exact b.correct n (by omega) high

end FiroozCount
#print axioms FiroozCount.flagsBlock

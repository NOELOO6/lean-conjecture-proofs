import RangeOracle
namespace FiroozCount

/-- A candidate table contains every prime in the interval. Its prefix ranks count its own bits. -/
structure PrimeCensus (lo hi before after : ℕ) where
  rank : ℕ → ℕ
  candidate : ℕ → Bool
  start : rank lo = before
  stop : rank hi = after
  step : ∀ n, lo ≤ n → n < hi → rank (n+1) = rank n + (candidate n).toNat
  includes : ∀ n, lo ≤ n → n < hi → n.Prime → candidate n = true

namespace PrimeCensus
variable {lo hi a b : ℕ} (c : PrimeCensus lo hi a b)

theorem dominates (i k : ℕ) (low : lo ≤ i) (high : i+k ≤ hi) :
    c.rank i + Nat.count Nat.Prime (i+k) ≤ c.rank (i+k) + Nat.count Nat.Prime i := by
  induction k with
  | zero => simp
  | succ k ih =>
    have prev := ih (by omega)
    have st := c.step (i+k) (by omega) (by omega)
    rw [show i+(k+1)=i+k+1 by omega,Nat.count_succ,st]
    by_cases hp : (i+k).Prime
    · simp [hp, c.includes _ (by omega) (by omega) hp] <;> omega
    · simp [hp] <;> omega

theorem exact_at (start : Nat.count Nat.Prime lo = a) (stop : Nat.count Nat.Prime hi = b)
    (n : ℕ) (low : lo ≤ n) (high : n ≤ hi) : c.rank n = Nat.count Nat.Prime n := by
  have p := c.dominates lo (n-lo) le_rfl (by omega)
  have q := c.dominates n (hi-n) low (by omega)
  rw [Nat.add_sub_of_le low, c.start, start] at p
  rw [Nat.add_sub_of_le high, c.stop, stop] at q
  omega

/-- One independently proved total makes every candidate bit and every prefix rank exact. -/
def certify (stop : Nat.count Nat.Prime hi = b) (start : Nat.count Nat.Prime lo = a) :
    CountRange lo hi a b where
  rank := c.rank
  primeAt := c.candidate
  sound _ := c.exact_at start stop
  end_count _ := stop
  bit_ok n low high := by
    have e := c.step n low high
    rw [c.exact_at start stop (n+1) (by omega) (by omega),c.exact_at start stop n low high.le,Nat.count_succ] at e
    by_cases hp : n.Prime
    · simp [hp,c.includes _ low high hp]
    · cases h : c.candidate n <;> simp_all

end PrimeCensus

def joinCensus {lo mid hi a b d : ℕ} (order : lo ≤ mid) (order' : mid ≤ hi)
    (l : PrimeCensus lo mid a b) (r : PrimeCensus mid hi b d) : PrimeCensus lo hi a d where
  rank n := if n ≤ mid then l.rank n else r.rank n
  candidate n := if n < mid then l.candidate n else r.candidate n
  start := if_pos order
    |>.trans l.start
  stop := by
    by_cases h : hi ≤ mid
    · have eq : hi=mid := by omega
      subst hi
      exact (if_pos le_rfl).trans (l.stop.trans (r.start.symm.trans r.stop))
    · exact (if_neg h).trans r.stop
  step n low high := by
    by_cases h : n < mid
    · simp [h,show n+1≤mid by omega,show n≤mid by omega,l.step n low h]
    · by_cases eq : n=mid
      · subst n
        simp [l.stop,←r.start,h,r.step mid le_rfl high]
      · simp [h,show ¬n≤mid by omega,show ¬n+1≤mid by omega,r.step n (by omega) high]
  includes n low high hp := by
    by_cases h : n<mid
    · simpa only [if_pos h] using l.includes n low h hp
    · simpa only [if_neg h] using r.includes n (by omega) high hp
end FiroozCount
#print axioms FiroozCount.PrimeCensus.certify

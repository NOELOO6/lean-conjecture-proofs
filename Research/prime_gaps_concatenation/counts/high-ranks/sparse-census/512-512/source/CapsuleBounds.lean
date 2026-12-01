import FactorCapsuleSpec
import WheelCensus
import PopTotal
namespace FiroozCount.Wheel30

/-- Turn the public bit mask from an independent factor certificate into an upper bound
for the difference of two actual prime counts, at arbitrary interior cut points. -/
theorem capsule_bound {start lanes mask lo hi left right nleft nright : ℕ}
    (big : 0<start) (width : 16*lanes<65535) (low : 30*start≤lo)
    (ord : lo≤hi) (high : hi≤30*(start+2*lanes))
    (sx : slot lo-8*start=left) (sy : slot hi-8*start=right)
    (fit : right≤16*lanes)
    (cover : FiroozCapsule.Covers start (16*lanes) mask)
    (a : popWords (mask%2^left) lanes=nleft)
    (b : popWords (mask%2^right) lanes=nright) :
    Nat.count Nat.Prime hi+nleft≤Nat.count Nat.Prime lo+nright := by
  let c:=censusTile (before:=0) big (by omega : 16*lanes<65536)
    (rfl : packedWords mask 0 lanes=_) (last:=rfl) (by
      intro i h pr
      apply cover i h
      rw [show 8*start+i=i+8*start by omega,shift_value] at pr
      change (30*start+value i).Prime
      rwa [Nat.add_comm])
  have result:=c.dominates lo (hi-lo) low (by omega)
  rw [Nat.add_sub_of_le ord] at result
  change 0+packedQuery mask (packedWords mask 0 lanes) (slot lo-8*start) + Nat.count Nat.Prime hi ≤
    0+packedQuery mask (packedWords mask 0 lanes) (slot hi-8*start) + Nat.count Nat.Prime lo at result
  have lf : left≤16*lanes := by
    have := slot_mono ord
    omega
  rw [sx,sy,packedQuery_spec rfl (by omega : 16*lanes<65536) lf,
    packedQuery_spec rfl (by omega : 16*lanes<65536) fit] at result
  rw [pop_prefix width lf] at a
  rw [pop_prefix width fit] at b
  omega

theorem join_capsule_bounds {a b c u v : ℕ}
    (l : Nat.count Nat.Prime b≤Nat.count Nat.Prime a+u)
    (r : Nat.count Nat.Prime c≤Nat.count Nat.Prime b+v) :
    Nat.count Nat.Prime c≤Nat.count Nat.Prime a+(u+v) := by omega

theorem capsule_delta {lo hi a b d : ℕ} (h : Nat.count Nat.Prime hi+a≤Nat.count Nat.Prime lo+b)
    (arith : b=a+d) : Nat.count Nat.Prime hi≤Nat.count Nat.Prime lo+d := by omega

theorem anchor_squeeze {p a b v u w : ℕ}
    (l : Nat.count Nat.Prime p≤a+u) (r : b≤Nat.count Nat.Prime p+w)
    (top : a+u=v) (bot : b=v+w) : Nat.count Nat.Prime p=v := by omega


/-- Use a separate arithmetic equality so conversion never evaluates a large closed prime count
while normalizing the sum of two small interval lengths. -/
theorem join_count_delta {a b c u v w : ℕ}
    (l : Nat.count Nat.Prime b ≤ Nat.count Nat.Prime a+u)
    (r : Nat.count Nat.Prime c ≤ Nat.count Nat.Prime b+v) (add : u+v=w) :
    Nat.count Nat.Prime c ≤ Nat.count Nat.Prime a+w := by
  rw [←add]
  exact join_capsule_bounds l r

/-- Two adjacent prime-count upper bounds must both be sharp when their sum
is exactly the observed change between the endpoints. -/
theorem midpoint_count {a b c lo mid hi u v : ℕ}
    (l : Nat.count Nat.Prime b ≤ Nat.count Nat.Prime a + u)
    (r : Nat.count Nat.Prime c ≤ Nat.count Nat.Prime b + v)
    (start : Nat.count Nat.Prime a=lo) (stop : Nat.count Nat.Prime c=hi)
    (leftSum : lo+u=mid) (rightSum : mid+v=hi) :
    Nat.count Nat.Prime b=mid := by
  rw [start] at l
  rw [stop] at r
  exact anchor_squeeze l r leftSum rightSum.symm

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.capsule_bound

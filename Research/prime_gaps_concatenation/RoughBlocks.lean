import RoughGrid
namespace FiroozCount.Wheel30

structure RoughBlock (level enter leave : ℕ→ℕ) (depth lo hi : ℕ) where
  rank : ℕ→ℕ→ℕ
  checked : MultipleRange level enter leave rank depth lo hi

def joinBlock {level enter between leave : ℕ→ℕ} {n lo mid hi : ℕ}
    (l : RoughBlock level enter between n lo mid) (r : RoughBlock level between leave n mid hi) :
    RoughBlock level enter leave n lo hi where
  rank i x := if x≤mid then l.rank i x else r.rank i x
  checked := by
    constructor
    · intro i h start x low high
      split
      · rename_i side;exact l.checked.values i h start x low side
      · rename_i side;exact r.checked.values i h (l.checked.end_count i h start) x (by omega) high
    · intro i h start;exact r.checked.end_count i h (l.checked.end_count i h start)

def blockCache {level enter leave : ℕ→ℕ} {n hi : ℕ} (a : RoughBlock level enter leave n 0 hi)
    (index : ℕ→ℕ) (fallback : ℕ→ℕ→Option ℕ) (p x : ℕ) :=
  let i:=index p
  if i≤n ∧ level i=p ∧ x≤hi then some (a.rank i x) else fallback p x

theorem block_cache_sound {level enter leave : ℕ→ℕ} {n hi : ℕ}
    (a : RoughBlock level enter leave n 0 hi) (index : ℕ→ℕ) (empty : ∀ i,enter i=0)
    {fallback : ℕ→ℕ→Option ℕ} (valid : CacheSound fallback) : CacheSound (blockCache a index fallback) := by
  intro p x v prime h
  simp only [blockCache] at h
  split at h
  · rename_i good
    have start : phi 0 (level (index p)).factorial=enter (index p) := by rw [empty,phi_zero]
    have val:=a.checked.values (index p) good.1 start x (Nat.zero_le _) good.2.2
    rw [good.2.1] at val
    exact (Option.some.inj h).symm.trans val
  · exact valid _ _ _ prime h
end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.block_cache_sound

import WheelOracle
namespace FiroozCount.Wheel30

structure TileChain (lanes left right start finish : ℕ) where
  get : ℕ→TileData
  initial : (get left).before=start
  final : (get right).before=finish
  valid : ∀ j,left≤j → j<right → TileValid (get j) (j*(16*lanes)) lanes (get (j+1)).before

def singleTile {lanes j start finish : ℕ} (tile : TileData) (enter : tile.before=start)
    (cert : TileValid tile (j*(16*lanes)) lanes finish) : TileChain lanes j (j+1) start finish where
  get k := if k=j then tile else ⟨0,0,finish,false⟩
  initial := by simp [enter]
  final := by simp
  valid k low high := by
    have e : k=j:=by omega
    subst k;simp only [if_true,Nat.add_one_ne_self,if_false];exact cert

def joinTiles {lanes lo mid hi a b c : ℕ}
    (l : TileChain lanes lo mid a b) (r : TileChain lanes mid hi b c) (lt : lo<mid) (le : mid≤hi) :
    TileChain lanes lo hi a c where
  get k := if k<mid then l.get k else r.get k
  initial := by simp [lt,l.initial]
  final := by simp [Nat.not_lt.mpr le,r.final]
  valid k low high := by
    by_cases inner : k+1<mid
    · simp [inner,show k<mid by omega,l.valid k low (by omega)]
    by_cases edge : k<mid
    · have eq : k+1=mid:=by omega
      simp only [edge,if_true,inner,if_false]
      have same : (r.get (k+1)).before=(l.get (k+1)).before := by rw [eq,r.initial,l.final]
      rw [same];exact l.valid k low edge
    · simp only [edge,if_false,inner]
      exact r.valid k (by omega) high

def ordinaryRank (get : ℕ→TileData) (size n : ℕ) := smallCount n+compressedRank get size (slot n)

def asRange {lanes blocks finish limit after : ℕ} (t : TileChain lanes 0 blocks 0 finish)
    (pos : 0<lanes) (bound : 16*lanes<65536) (fits : slot (limit+1)<blocks*(16*lanes))
    (endvalue : ordinaryRank t.get (16*lanes) (limit+1)=after) : CountRange 0 (limit+1) 0 after where
  rank := ordinaryRank t.get (16*lanes)
  primeAt := bitAt t.get (16*lanes)
  sound _ n _ high := by
    rw [ordinaryRank,compressed_ok pos bound t.initial (fun j H=>t.valid j (Nat.zero_le _) H) _ ((slot_mono high).trans_lt fits)]
    exact (split_count n).symm
  end_count _ := by
    rw [←endvalue,ordinaryRank,compressed_ok pos bound t.initial (fun j H=>t.valid j (Nat.zero_le _) H) _ fits]
    exact split_count _
  bit_ok n _ top := bitAt_spec pos (fun j H=>t.valid j (Nat.zero_le _) H) fits n (by omega)

theorem whole_mask {y base width val : ℕ} {ps : List ℕ}
    (plist : ps=fastList y) (seven : 7≤y)
    (check : wheelBits width base ((wheelPrimes ps).map (wheelRow width)) (smallMask ps)=val)
    (safe : ∀ i<width,value (base+i)<(y+1)^2) (i : ℕ) (within : i<width) :
    val.testBit i=true ↔ (value (base+i)).Prime := by
  rw [←check,plist,fastList_spec]
  exact wheel_bits_spec seven within (safe _ within)

theorem fit_block {base width y ceiling : ℕ} (index : base+width≤8*ceiling)
    (cap : 30*ceiling≤(y+1)^2) (i : ℕ) (h : i<width) : value (base+i)<(y+1)^2 :=
  (val_lt_blocks (k:=ceiling) (by omega)).trans_le cap

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.asRange

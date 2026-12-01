import PackedRange
import RoughTable
namespace FiroozCount

structure RoughRange (a lo hi before after : ℕ) where
  rank : ℕ→ℕ
  sound : phi lo a.factorial=before → ∀ x,lo≤x → x≤hi → rank x=phi x a.factorial
  end_count : phi lo a.factorial=before → phi hi a.factorial=after

def joinRough {a lo mid hi b c d : ℕ} (l : RoughRange a lo mid b c)
    (r : RoughRange a mid hi c d) : RoughRange a lo hi b d where
  rank x := if x<mid then l.rank x else r.rank x
  sound start x left right := by
    split
    · rename_i h;exact l.sound start _ left h.le
    · exact r.sound (l.end_count start) _ (by omega) right
  end_count start := r.end_count (l.end_count start)

def roughSlice {a j lanes bits table before after : ℕ} {ps : List ℕ}
    (primes : ps=fastList a) (seven : 7≤a) (width : 16*lanes<65536)
    (mask : bits=RoughRank.roughBits (16*lanes) (j*(16*lanes)) (ps.map (rowOf (16*lanes))))
    (pre : table=packedWords bits 0 lanes)
    (last : before+packedQuery bits table (16*lanes)=after) :
    RoughRange a (j*(16*lanes)) ((j+1)*(16*lanes)) before after := by
  let w:=16*lanes
  let gen i := RoughRank.roughBits w (i*w) (rowsOf w a)
  have sound : RoughRank.source (fun t=>(t+1).Coprime a.factorial) gen w ((j+1)*w) := by
    intro i r hr _
    exact RoughRank.rough_bits_spec seven hr
  have bit : gen j=bits := by simp only [gen,w,mask,primes,fastList_spec,rowsOf]
  have equal (k : ℕ) (fits : k≤w) :
      phi (j*w+k) a.factorial=phi (j*w) a.factorial+packedQuery bits table k := by
    have endp : (j+1)*w=j*w+w:=Nat.succ_mul _ _
    have h:=RoughRank.leaf_rank sound (by omega : w≤524288) j k fits (by omega)
    rw [bit,rankPrefix_spec _ _ (by omega)] at h
    rw [RoughRank.phi_count,RoughRank.phi_count,packedQuery_spec pre width fits]
    exact h
  refine ⟨fun x=>before+packedQuery bits table (x-j*w),?_,?_⟩
  · intro start x lower upper
    change x≤(j+1)*w at upper
    rw [Nat.succ_mul] at upper
    have h:=equal (x-j*w) (by omega)
    rw [Nat.add_sub_of_le lower,start] at h;exact h.symm
  · intro start
    have h:=equal w le_rfl
    rw [start,last] at h
    change phi ((j+1)*w) a.factorial=after
    rw [Nat.succ_mul j w]
    exact h

structure PhiAccess (a cap : ℕ) where
  get : ℕ→ℕ
  sound : ∀ x≤cap,get x=phi x a.factorial

def roughAccess {a cap haveCount : ℕ} (range : RoughRange a 0 cap 0 haveCount) : PhiAccess a cap :=
  ⟨range.rank,fun x fit=>range.sound (phi_zero _) x (Nat.zero_le _) fit⟩

def periodicAccess {a cap : ℕ} (period total : ℕ) (row : PhiAccess a cap) (x : ℕ) :=
  x/period*total + row.get (x%period)

theorem periodicAccess_spec {a cap period total k : ℕ} (row : PhiAccess a cap)
    (pos : 0<period) (fit : period≤cap) (divides : period∣a.factorial)
    (power : a.factorial∣period^k) (full : row.get period=total) (x : ℕ) :
    periodicAccess period total row x=phi x a.factorial := by
  rw [periodicAccess,reduced_period divides power x,←full,row.sound period fit,
    row.sound (x%period) ((Nat.mod_lt _ pos).le.trans fit)]

def cacheRanges {cap : ℕ} (select : ∀ p,Option (PhiAccess p cap))
    (other : ℕ→ℕ→Option ℕ) (p x : ℕ) : Option ℕ :=
  if x≤cap then
    match select p with
    | some row => some (row.get x)
    | none => other p x
  else other p x

theorem cacheRanges_sound {cap : ℕ} (select : ∀ p,Option (PhiAccess p cap))
    {other : ℕ→ℕ→Option ℕ} (old : CacheSound other) : CacheSound (cacheRanges select other) := by
  intro p x v prime h
  unfold cacheRanges at h
  split at h
  · rename_i fit;split at h
    · rename_i row _;simp only [Option.some.injEq] at h;rw [←h,row.sound x fit]
    · exact old p x v prime h
  · exact old p x v prime h

end FiroozCount
#print axioms FiroozCount.cacheRanges_sound

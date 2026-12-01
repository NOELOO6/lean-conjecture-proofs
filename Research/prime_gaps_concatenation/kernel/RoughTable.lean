import FlatGlobal
import CacheLoss
import Wheel13
namespace FiroozCount

structure RoughRow (p cap : ℕ) where
  bits : ℕ
  table : ℕ
  valid : ∀ n≤cap, flatQuery bits table n=phi n p.factorial

theorem roughTableEntry {bits table bytes y : ℕ} {ps : List ℕ}
    (primes : ps=fastList y) (mask : bits=RoughRank.roughBits (8*bytes) 0 (ps.map (rowOf (8*bytes))))
    (pre : table=bytePrefixes bits 0 bytes) (seven : 7≤y) (width : 8*bytes≤524288)
    (n : ℕ) (fits : n≤8*bytes) :
    flatQuery bits table n = phi n y.factorial := by
  let w := 8*bytes
  let gen j := RoughRank.roughBits w (j*w) (rowsOf w y)
  have sound : RoughRank.source (fun t => (t+1).Coprime y.factorial) gen w w := by
    intro j i hi _
    exact RoughRank.rough_bits_spec seven hi
  have one := RoughRank.leaf_rank sound width 0 n fits (by simpa using fits)
  have b : gen 0=bits := by simp only [gen,Nat.zero_mul,mask,primes,fastList_spec,rowsOf,w]
  rw [flatQuery_spec pre (by omega) n fits,RoughRank.phi_count]
  simpa only [Nat.zero_mul,Nat.zero_add,Nat.count_zero,b,rankPrefix_spec _ _ (fits.trans width)] using one.symm

def localCache {cap : ℕ} (get : ∀ p, Option (RoughRow p cap)) (p x : ℕ) : Option ℕ :=
  if x≤cap then (get p).map (fun z => flatQuery z.bits z.table x)
  else if p=13 then some (W13.value x) else none

theorem localCache_sound {cap : ℕ} (get : ∀ p, Option (RoughRow p cap)) :
    CacheSound (localCache get) := by
  intro p x v _ h
  unfold localCache at h
  split at h
  · rename_i hx
    cases z : get p with
    | none => simp [z] at h
    | some row => simp [z] at h; rw [←h];exact row.valid x hx
  · split at h
    · rename_i hp; subst p; simpa using h.symm.trans (congrArg some (W13.value_spec x))
    · simp at h

end FiroozCount
#print axioms FiroozCount.localCache_sound

import CacheLoss
import RangeOracle
import Triangular
namespace FiroozCount

def triangleFast (n : ℕ) := n*(n-1)/2

theorem triangleFast_spec (n : ℕ) : triangleFast n=triangle n := by
  unfold triangleFast; rw [←twice_triangle];omega

theorem sumValues_congr {f g : ℕ→ℕ} (ps : List ℕ) (h : ∀ p∈ps,f p=g p) :
    sumValues f ps=sumValues g ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih => rw [sumValues,sumValues,h _ List.mem_cons_self,ih (fun q hq => h q (List.mem_cons_of_mem _ hq))]

def querySum (sel : ℕ→Bool) (f : ℕ→ℕ) (base len : ℕ) := sumValues f (desc sel base len)

theorem querySum_split (sel : ℕ→Bool) (f : ℕ→ℕ) (lo a b : ℕ) :
    querySum sel f lo (a+b)=querySum sel f (lo+a) b + querySum sel f lo a := by
  simp only [querySum,desc_append,sumValues_append]

theorem triangle_count {cache : ℕ→ℕ→Option ℕ} (valid : CacheSound cache)
    {pc : ℕ→ℕ} {sel : ℕ→Bool} {limit x y val removed sums : ℕ} {ps : List ℕ}
    (oracle : ∀ t≤limit,pc t=t.primeCounting)
    (seven : 7≤y) (within : y≤x) (cut : x<(y+1)^3) (sev : 7≤x.sqrt)
    (root : x.sqrt≤limit) (upper : x/(y+1)≤limit) (low : y≤x.sqrt)
    (plist : ps=fastLevels y)
    (qs : desc sel (y+1) (x.sqrt-y)=(fastList x.sqrt).filter (fun p => y<p))
    (pcheck : cachedLosses cache pc limit x ps (ps.length+4)=removed)
    (qcheck : querySum sel (fun p => pc (x/p)) (y+1) (x.sqrt-y)=sums)
    (numeric : phi210 x-removed+(ps.length+4)-1-
      (sums+triangleFast (ps.length+4)-triangleFast (pc x.sqrt))=val) :
    x.primeCounting=val := by
  have eq := meisselWith_spec Nat.primeCounting (limit:=limit) (fun _ _ => rfl) seven within cut sev root upper
  rw [←eq];unfold meisselWith;dsimp only
  rw [evalFast_spec Nat.primeCounting limit (fun _ _ => rfl) seven]
  have corr := semiprime_triangle (x:=x) sev low
  have primeSum : sumValues (fun p => (x/p).primeCounting) (outerList x y)=sums := by
    unfold querySum at qcheck
    rw [qs,fastList_spec] at qcheck
    rw [←qcheck]
    apply sumValues_congr
    intro p hp
    have mem : p∈outer x y := by rw [←outerList_spec sev,List.mem_toFinset];exact hp
    have le : y+1≤p := (mem_outer.mp mem).2.1
    exact (oracle _ ((Nat.div_le_div_left le (by omega)).trans upper)).symm
  rw [primeSum] at corr
  rw [plist,fastLevels_spec] at pcheck numeric
  rw [cachedLosses_equiv cache valid _ _ oracle seven] at pcheck
  have part := losses_spec pc limit oracle seven x
  rw [pcheck] at part
  have length := levels_length seven
  rw [triangleFast_spec,triangleFast_spec,oracle _ root,length] at numeric
  omega
end FiroozCount
#print axioms FiroozCount.triangle_count

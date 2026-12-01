import Cached
namespace FiroozCount
def cachedLosses (cache : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (limit x : ℕ) : List ℕ → ℕ → ℕ
  | [],_ => 0
  | p::ps,k => evalCached cache pc limit ps (k-1) (x/p) + cachedLosses cache pc limit x ps (k-1)

theorem cached_split (cache : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (limit x n : ℕ) (ps : List ℕ) (k : ℕ) :
    cachedLosses cache pc limit x ps k = cachedSlice cache pc limit x n ps k + cachedLosses cache pc limit x (ps.drop n) (k-n) := by
  induction n generalizing ps k with
  | zero => simp [cachedSlice]
  | succ n ih =>
    cases ps with
    | nil => simp [cachedLosses,cachedSlice]
    | cons p ps =>
      rw [cachedLosses,cachedSlice,List.drop_succ_cons,ih ps (k-1),Nat.add_assoc]
      have e : k-1-n=k-(n+1) := by omega
      rw [e]

theorem cachedLosses_equiv (cache : ℕ→ℕ→Option ℕ) (valid : CacheSound cache)
    (pc : ℕ→ℕ) (limit : ℕ) (oracle : ∀ t≤limit,pc t=t.primeCounting)
    {a : ℕ} (ha : 7≤a) (x : ℕ) :
    cachedLosses cache pc limit x (levels a) ((levels a).length+4) =
    losses pc limit x (levels a) ((levels a).length+4) := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases start : a+1=7
    · rw [start,show levels 7=[] by decide +kernel]; rfl
    have gt : 7<a+1 := by omega
    rw [levels]
    by_cases hp : (a+1).Prime
    · rw [if_pos ⟨gt,hp⟩,cachedLosses,losses]
      have k : ((a+1)::levels a).length+4-1 = (levels a).length+4 := by simp
      rw [k,evalCached_spec cache valid pc limit oracle (by omega),evalFast_spec pc limit oracle (by omega),ih (by omega)]
    · rw [if_neg (fun h => hp h.2)]
      exact ih (by omega)

theorem cached_from_losses {cache : ℕ→ℕ→Option ℕ} (valid : CacheSound cache)
    {pc : ℕ→ℕ} {limit x y val removed two : ℕ} {ps qs : List ℕ}
    (oracle : ∀ t≤limit, pc t=t.primeCounting)
    (seven : 7≤y) (within : y≤x) (cut : x<(y+1)^3) (sev : 7≤x.sqrt)
    (root : x.sqrt≤limit) (upper : x/(y+1)≤limit)
    (small : ps=fastLevels y) (large : qs=(fastList x.sqrt).filter (fun p => y<p))
    (pcheck : cachedLosses cache pc limit x ps (ps.length+4)=removed)
    (qcheck : sumValues (fun p => pc (x/p) - pc (p-1)) qs=two)
    (result : phi210 x-removed+(ps.length+4)-1-two=val) : x.primeCounting=val := by
  apply from_losses oracle seven within cut sev root upper small large _ qcheck result
  rw [small,fastLevels_spec] at pcheck ⊢
  rwa [←cachedLosses_equiv cache valid _ _ oracle seven]

end FiroozCount
#print axioms FiroozCount.cached_from_losses

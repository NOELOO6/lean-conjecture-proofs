import Frozen
namespace FiroozCount

/-- Sieve contributions obtained by singling out each removed prime. -/
def losses (pc : ℕ→ℕ) (limit x : ℕ) : List ℕ → ℕ → ℕ
  | [],_ => 0
  | p::ps,k => evalFast pc limit ps (k-1) (x/p) + losses pc limit x ps (k-1)

theorem losses_spec (pc : ℕ→ℕ) (limit : ℕ) (oracle : ∀ t≤limit,pc t=t.primeCounting)
    {a : ℕ} (ha : 7≤a) (x : ℕ) :
    phi x a.factorial + losses pc limit x (levels a) ((levels a).length+4) = phi210 x := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases start : a+1=7
    · rw [start,show levels 7=[] by decide +kernel,losses,Nat.add_zero,phi210_spec,phi_seven]
    have gt : 7<a+1 := by omega
    have old := ih (by omega)
    rw [levels]
    by_cases hp : (a+1).Prime
    · rw [if_pos ⟨gt,hp⟩,losses]
      have k : ((a+1)::levels a).length+4-1 = (levels a).length+4 := by simp
      rw [k,evalFast_spec pc limit oracle (by omega),Nat.factorial_succ]
      have h := phi_step x a.factorial (a+1) hp
        (hp.coprime_iff_not_dvd.mpr (fun d => by have := hp.dvd_factorial.mp d; omega))
      omega
    · rw [if_neg (fun h => hp h.2),phi_composite hp x (by omega)]
      exact old

def lossSlice (pc : ℕ→ℕ) (limit x : ℕ) : ℕ → List ℕ → ℕ → ℕ
  | 0,_,_ => 0
  | _+1,[],_ => 0
  | n+1,p::ps,k => evalFast pc limit ps (k-1) (x/p) + lossSlice pc limit x n ps (k-1)

theorem slice_split (pc : ℕ→ℕ) (limit x n : ℕ) (ps : List ℕ) (k : ℕ) :
    losses pc limit x ps k = lossSlice pc limit x n ps k + losses pc limit x (ps.drop n) (k-n) := by
  induction n generalizing ps k with
  | zero => simp [lossSlice]
  | succ n ih =>
    cases ps with
    | nil => simp [losses,lossSlice]
    | cons p ps =>
      rw [losses,lossSlice,List.drop_succ_cons,ih ps (k-1),Nat.add_assoc]
      have e : k-1-n=k-(n+1) := by omega
      rw [e]

theorem frozenCountLoss {w d tableY limit x y val removed two : ℕ} {tree : RankTree} {ps qs : List ℕ}
    (width : w≤524288) (tseven : 7≤tableY) (tfit : limit+1≤2^d*w) (tsafe : limit<(tableY+1)^2)
    (seven : 7≤y) (within : y≤x) (cut : x<(y+1)^3) (sev : 7≤x.sqrt)
    (root : x.sqrt≤limit) (upper : x/(y+1)≤limit)
    (tab : tree=readyTable w d tableY) (small : ps=fastLevels y)
    (large : qs=(fastList x.sqrt).filter (fun p => y<p))
    (pcheck : losses (lookup w d tree) limit x ps (ps.length+4)=removed)
    (qcheck : sumValues (fun p => lookup w d tree (x/p) - lookup w d tree (p-1)) qs=two)
    (result : phi210 x-removed+(ps.length+4)-1-two=val) : x.primeCounting=val := by
  have ready : readyTable w d tableY = primeTable w d tableY := by
    simp only [readyTable,primeTable,rowsOf,fastList_spec]
  have pc : ∀ t≤limit, lookup w d tree t = t.primeCounting := by
    intro t ht; rw [tab,ready]; exact lookup_spec width tseven (by omega) (by omega)
  apply frozenCount width tseven tfit tsafe seven within cut sev root upper tab small large _ qcheck result
  rw [small,fastLevels_spec] at pcheck ⊢
  rw [evalFast_spec _ _ pc seven]
  have eq := losses_spec _ _ pc seven x
  omega

end FiroozCount
#print axioms FiroozCount.frozenCountLoss

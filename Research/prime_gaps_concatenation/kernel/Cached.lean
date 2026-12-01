import RoughRank
namespace FiroozCount

def CacheSound (cache : ℕ → ℕ → Option ℕ) :=
  ∀ p x v, p.Prime → cache p x=some v → v=phi x p.factorial

def evalCached (cache : ℕ → ℕ → Option ℕ) (pc : ℕ→ℕ) (limit : ℕ) : List ℕ → ℕ → ℕ → ℕ
  | [],_,x => phi210 x
  | p::ps,k,x =>
    if x=0 then 0 else if x≤p then 1
    else if x≤limit ∧ x < (p+1)*(p+1) then pc x + 1 - k
    else match cache p x with
      | some v => v
      | none => evalCached cache pc limit ps (k-1) x - evalCached cache pc limit ps (k-1) (x/p)

theorem evalCached_spec (cache : ℕ → ℕ → Option ℕ) (valid : CacheSound cache) (pc : ℕ→ℕ) (limit : ℕ) (oracle : ∀ t≤limit, pc t=t.primeCounting)
    {a : ℕ} (ha : 7 ≤ a) (x : ℕ) :
    evalCached cache pc limit (levels a) ((levels a).length+4) x = phi x a.factorial := by
  induction a generalizing x with
  | zero => omega
  | succ a ih =>
    by_cases start : a+1=7
    · rw [start,show levels 7=[] by decide +kernel,evalCached,phi210_spec,phi_seven]
    have gt : 7<a+1 := by omega
    rw [levels]
    by_cases hp : (a+1).Prime
    · rw [if_pos ⟨gt,hp⟩,evalCached]
      by_cases zero : x=0
      · simp [zero,phi_zero]
      rw [if_neg zero]
      by_cases short : x≤a+1
      · rw [if_pos short,phi_small (by omega) short]
      rw [if_neg short]
      by_cases fast : x≤limit ∧ x<(a+1+1)*(a+1+1)
      · rw [if_pos fast,oracle _ fast.1]
        have formula := full_sieve (by omega : 1≤x) (by omega : a+1≤x)
          (by simpa only [pow_two] using fast.2)
        have pc' := levels_length (a:=a+1) (by omega)
        rw [levels,if_pos ⟨gt,hp⟩] at pc'
        omega
      rw [if_neg fast]
      have k : ((a+1)::levels a).length+4-1 = (levels a).length+4 := by simp
      cases found : cache (a+1) x with
      | some v => exact valid _ _ _ hp found
      | none =>
        dsimp only
        rw [k,ih (by omega),ih (by omega),Nat.factorial_succ]
        have h := phi_step x a.factorial (a+1) hp
          (hp.coprime_iff_not_dvd.mpr (fun d => by have := hp.dvd_factorial.mp d; omega))
        omega
    · rw [if_neg (fun h => hp h.2),ih (by omega)]
      exact (phi_composite hp x (by omega)).symm

theorem coprime_period {a w k : ℕ} (fwd : w∣a.factorial) (rev : a.factorial∣w^k) (n : ℕ) :
    n.Coprime a.factorial ↔ n.Coprime w :=
  ⟨fun h => h.coprime_dvd_right fwd,fun h => (h.pow_right k).coprime_dvd_right rev⟩

theorem reduced_period {a w k : ℕ} (fwd : w∣a.factorial) (rev : a.factorial∣w^k) (n : ℕ) :
    phi n a.factorial = (n/w)*phi w a.factorial + phi (n%w) a.factorial := by
  have eq := phi_congr (coprime_period fwd rev)
  rw [eq n,eq w,eq (n%w),phi_quot w n]

def cachedSlice (cache : ℕ→ℕ→Option ℕ) (pc : ℕ→ℕ) (limit x : ℕ) : ℕ→List ℕ→ℕ→ℕ
  | 0,_,_ => 0
  | _+1,[],_ => 0
  | n+1,p::ps,k => evalCached cache pc limit ps (k-1) (x/p) + cachedSlice cache pc limit x n ps (k-1)

theorem slice_equiv (cache : ℕ→ℕ→Option ℕ) (valid : CacheSound cache)
    (pc : ℕ→ℕ) (limit : ℕ) (oracle : ∀ t≤limit,pc t=t.primeCounting)
    {a : ℕ} (ha : 7≤a) (x n : ℕ) :
    cachedSlice cache pc limit x n (levels a) ((levels a).length+4) =
    lossSlice pc limit x n (levels a) ((levels a).length+4) := by
  induction a generalizing n with
  | zero => omega
  | succ a ih =>
    by_cases start : a+1=7
    · rw [start,show levels 7=[] by decide +kernel]; cases n <;> rfl
    have gt : 7<a+1 := by omega
    rw [levels]
    by_cases hp : (a+1).Prime
    · rw [if_pos ⟨gt,hp⟩]
      cases n with
      | zero => rfl
      | succ n =>
        rw [cachedSlice,lossSlice]
        have k : ((a+1)::levels a).length+4-1 = (levels a).length+4 := by simp
        rw [k,evalCached_spec cache valid pc limit oracle (by omega),evalFast_spec pc limit oracle (by omega),ih (by omega)]
    · rw [if_neg (fun h => hp h.2)]
      exact ih (by omega) n

end FiroozCount
#print axioms FiroozCount.evalCached_spec
#print axioms FiroozCount.slice_equiv

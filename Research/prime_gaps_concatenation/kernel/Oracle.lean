import RankTree
namespace FiroozCount

def primeTable (w d y : ℕ) : RankTree :=
  let rows := rowsOf w y
  let small := flags (listPrimes y)
  build (fun j => primeBits w (j*w) rows small) w d 0

def lookup (w d : ℕ) (tree : RankTree) (n : ℕ) := tree.rankAt w d (n+1)

theorem lookup_spec {w d y n : ℕ} (width : w≤524288) (seven : 7≤y)
    (fit : n+1≤2^d*w) (cap : n<(y+1)^2) :
    lookup w d (primeTable w d y) n = n.primeCounting := by
  let gen j := primeBits w (j*w) (rowsOf w y) (flags (listPrimes y))
  have cert : bitSource gen w ((y+1)^2) := fun j i hi hc => bits_spec seven hi hc
  have eq := tree_prefix cert width d 0 (n+1) fit (by simpa using cap)
  simpa only [Nat.zero_mul,Nat.zero_add,Nat.count_zero,lookup,primeTable,gen,Nat.primeCounting,Nat.primeCounting'] using eq.symm

def evalFast (pc : ℕ→ℕ) (limit : ℕ) : List ℕ → ℕ → ℕ → ℕ
  | [],_,x => phi210 x
  | p::ps,k,x =>
    if x=0 then 0 else if x≤p then 1
    else if x≤limit ∧ x < (p+1)*(p+1) then pc x + 1 - k
    else evalFast pc limit ps (k-1) x - evalFast pc limit ps (k-1) (x/p)

theorem evalFast_spec (pc : ℕ→ℕ) (limit : ℕ) (oracle : ∀ t≤limit, pc t=t.primeCounting)
    {a : ℕ} (ha : 7 ≤ a) (x : ℕ) :
    evalFast pc limit (levels a) ((levels a).length+4) x = phi x a.factorial := by
  induction a generalizing x with
  | zero => omega
  | succ a ih =>
    by_cases start : a+1=7
    · rw [start,show levels 7=[] by decide +kernel,evalFast,phi210_spec,phi_seven]
    have gt : 7<a+1 := by omega
    rw [levels]
    by_cases hp : (a+1).Prime
    · rw [if_pos ⟨gt,hp⟩,evalFast]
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
      rw [k,ih (by omega),ih (by omega),Nat.factorial_succ]
      have h := phi_step x a.factorial (a+1) hp
        (hp.coprime_iff_not_dvd.mpr (fun d => by have := hp.dvd_factorial.mp d; omega))
      omega
    · rw [if_neg (fun h => hp h.2),ih (by omega)]
      exact (phi_composite hp x (by omega)).symm

end FiroozCount
#print axioms FiroozCount.evalFast_spec

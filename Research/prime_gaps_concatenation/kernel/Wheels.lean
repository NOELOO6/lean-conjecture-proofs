import Cached
namespace FiroozCount

def roughTree (w d : ℕ) (ps : List ℕ) :=
  build (fun j => RoughRank.roughBits w (j*w) (ps.map (rowOf w))) w d 0

theorem roughTable_spec {w d y : ℕ} {ps : List ℕ} {t : RankTree}
    (primes : ps=fastList y) (tree : t=roughTree w d ps)
    (bound : w≤524288) (seven : 7≤y) (n : ℕ) (fit : n≤2^d*w) :
    t.rankAt w d n = phi n y.factorial := by
  apply RoughRank.rough_oracle (limit:=2^d*w) _ bound le_rfl tree _ fit
  intro j i hi _
  rw [primes,fastList_spec]
  exact RoughRank.rough_bits_spec seven hi

def wheelPhi (period periodCount w d : ℕ) (tree : RankTree) (x : ℕ) :=
  x/period*periodCount + tree.rankAt w d (x%period)

theorem wheelPhi_spec {w d y period periodCount k : ℕ} {ps : List ℕ} {t : RankTree}
    (primes : ps=fastList y) (tree : t=roughTree w d ps)
    (bound : w≤524288) (seven : 7≤y) (pos : 0<period) (fit : period≤2^d*w)
    (dvd : period∣y.factorial) (pow : y.factorial∣period^k)
    (checked : t.rankAt w d period=periodCount) (x : ℕ) :
    wheelPhi period periodCount w d t x = phi x y.factorial := by
  rw [reduced_period dvd pow x,wheelPhi,←checked,
    roughTable_spec primes tree bound seven _ fit,
    roughTable_spec primes tree bound seven _ ((Nat.mod_lt _ pos).le.trans fit)]

end FiroozCount
#print axioms FiroozCount.wheelPhi_spec

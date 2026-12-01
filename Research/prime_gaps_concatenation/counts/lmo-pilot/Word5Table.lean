import Word5Rows0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.WordCert5
def table : CountRange 0 2560 0 375 := group0
def pc (t : ℕ) := table.rank (t+1)
def sel := table.primeAt
theorem oracle : ∀ t≤2127,pc t=t.primeCounting := range_oracle table (by decide)
theorem primes_match : desc sel 47 270=(fastList 316).filter (fun p=>46<p) := range_primes (y:=46) (root:=316) table (by decide) (by decide) (by decide)
def ps : List ℕ := eval% fastLevels 46
theorem ps_ok : ps=fastLevels 46 := by decide +kernel
def p0 := ps
def k0 := ps.length+4
def valAt (p : ℕ) := pc (99999/p)
def p1 := p0.drop 8
def k1 := k0-8
def p2 := p1.drop 8
def k2 := k1-8
end FiroozCount.WordCert5

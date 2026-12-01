import Word5Rows0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.WordCert5
open Wheel30
def chain : TileChain 16 0 1 0 159 := group0
def table : CountRange 0 541 0 99 := asRange chain (by decide) (by decide) (by decide +kernel) (by decide +kernel)
def pc (t : ℕ) := table.rank (t+1)
def sel := table.primeAt
theorem oracle : ∀ t≤540,pc t=t.primeCounting := range_oracle table (by decide)
theorem primes_match : desc sel 185 132=(fastList 316).filter (fun p=>184<p) := range_primes (y:=184) (root:=316) table (by decide) (by decide) (by decide)
theorem sel_ok (n : ℕ) (h : n≤540) : sel n=decide n.Prime := table.bit_ok n (Nat.zero_le _) (by omega)
def valAt (p : ℕ) := pc (99999/p)
end FiroozCount.WordCert5

import Lmo5FactorCheck0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem fr0_185 : (i : ℕ) → (0 ≤ i) → (i < 185) → ftest i=true := check_join (f:=ftest) (mid:=128) fr0 fr128
theorem factor_ok (n : ℕ) (fit : n≤184) : factors.least n=n.minFac ∧ factors.sign n=factorSign n :=
  checked_factor_lookup factors primeBit 184 primeBit_ok fr0_185 n fit
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.factor_ok

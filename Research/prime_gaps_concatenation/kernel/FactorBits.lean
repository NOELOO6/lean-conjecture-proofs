import FactorOracle
import DagPackets
namespace FiroozCount

theorem checked_factor_lookup (t : FactorLookup) (isPrime : ℕ→Bool) (cap : ℕ)
    (goodPrime : ∀ p≤cap,isPrime p=decide p.Prime)
    (h : ∀ i,0 ≤ i → i < cap+1 → t.check isPrime i=true) (n : ℕ) (bound : n≤cap) :
    t.least n=n.minFac ∧ t.sign n=factorSign n :=
  t.sound isPrime (fun p hp h=>of_decide_eq_true ((goodPrime p hp).symm.trans h))
    (fun i hi=>h i (Nat.zero_le _) (by omega)) n bound

end FiroozCount
#print axioms FiroozCount.checked_factor_lookup

import ParityLedger
import DivisorParity5Sum
import CheckedPrimePowers5
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount FiroozCount.PrimeParity
namespace DivisorParity5End
theorem prime_parity : (99999:ℕ).primeCounting%2=0 :=
  prime_parity_from_sum (s:=316) (by decide +kernel) (by decide) DivisorParity5Sum.checked FiroozCount.CheckedPrimePowers5.higher (by decide)
#print axioms prime_parity
end DivisorParity5End

import ParityLedger
import DivisorParity15Sum
import CheckedPrimePowers15
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount FiroozCount.PrimeParity
namespace DivisorParity15End
theorem prime_parity : (999999999999999:ℕ).primeCounting%2=1 :=
  prime_parity_from_sum (s:=31622776) (by decide +kernel) (by decide) DivisorParity15Sum.checked FiroozCount.CheckedPrimePowers15.higher (by decide)
#print axioms prime_parity
end DivisorParity15End

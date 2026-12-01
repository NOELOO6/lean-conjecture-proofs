import ParityLedger
import DivisorParity14Sum
import CheckedPrimePowers14
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open FiroozCount FiroozCount.PrimeParity
namespace DivisorParity14End
theorem prime_parity : (99999999999999:ℕ).primeCounting%2=0 :=
  prime_parity_from_sum (s:=9999999) (by decide +kernel) (by decide) DivisorParity14Sum.checked FiroozCount.CheckedPrimePowers14.higher (by decide)
#print axioms prime_parity
end DivisorParity14End

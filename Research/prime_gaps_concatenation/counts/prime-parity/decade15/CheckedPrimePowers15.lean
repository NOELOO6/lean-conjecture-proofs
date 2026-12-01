import Word14Table
import PowerColumns
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CheckedPrimePowers15
def roots (k : ℕ) := if k=1 then 999999999999999 else ([31622776, 99999, 5623, 999, 316, 138, 74, 46, 31, 23, 17, 14, 11, 9, 8, 7, 6, 6, 5, 5, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List ℕ).getD (k-2) 0
theorem higher : PrimeParity.primePowers 999999999999999=(999999999999999:ℕ).primeCounting+1962689 :=
  PrimeParity.higher_certificate (n:=48) roots WordCert14.pc WordCert14.oracle
    (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end FiroozCount.CheckedPrimePowers15
#print axioms FiroozCount.CheckedPrimePowers15.higher

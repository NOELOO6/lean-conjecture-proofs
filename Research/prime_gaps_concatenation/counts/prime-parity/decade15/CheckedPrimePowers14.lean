import Word14Table
import PowerColumns
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CheckedPrimePowers14
def roots (k : ℕ) := if k=1 then 99999999999999 else ([9999999, 46415, 3162, 630, 215, 99, 56, 35, 25, 18, 14, 11, 9, 8, 7, 6, 5, 5, 5, 4, 4, 4, 3, 3, 3, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List ℕ).getD (k-2) 0
theorem higher : PrimeParity.primePowers 99999999999999=(99999999999999:ℕ).primeCounting+670121 :=
  PrimeParity.higher_certificate (n:=45) roots WordCert14.pc WordCert14.oracle
    (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by decide +kernel)
end FiroozCount.CheckedPrimePowers14
#print axioms FiroozCount.CheckedPrimePowers14.higher

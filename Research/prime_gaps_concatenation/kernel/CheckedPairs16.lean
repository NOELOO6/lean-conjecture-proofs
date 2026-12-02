import SemiprimeEndpoint
import Total16Result

namespace FiroozCount
open scoped BigOperators
set_option maxRecDepth 100000

/-- The finite sum counted here is the semiprime term in Meissel's formula. -/
theorem correction16 :
    ∑ p ∈ outer 9999999999999999 861772,
      (((9999999999999999 : ℕ)/p).primeCounting - (p-1).primeCounting) =
      134415413869943 :=
  semiprime_endpoint (x := 9999999999999999) (y := 861772) (r := 99999999)
    (pc := WordCert16.pc) (sel := WordCert16.sel) (limit := 11603983879)
    (c := 134415413869943) WordCert16.oracle
    (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide)
    (by decide) (by decide) (by decide) (by decide)
    WordCert16.primes_match WordCert16.semiprime_correction

end FiroozCount
#print axioms FiroozCount.correction16

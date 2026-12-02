import SemiprimeEndpoint
import Total16Result

namespace FiroozCount
open scoped BigOperators
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

private theorem finite_sum (pc : ℕ → ℕ) (sel : ℕ → Bool) (value : ℕ → ℕ)
    (value_eq : value = fun p => pc (9999999999999999 / p))
    (ranks : ∀ t ≤ 11603983879, pc t = t.primeCounting)
    (primes : desc sel 861773 99138227 = (fastList 99999999).filter (fun p => 861772 < p))
    (total : querySum sel value 861773 99138227 +
       triangleFast (pc 861772) - triangleFast (pc 99999999) = 134415413869943) :
    ∑ p ∈ outer 9999999999999999 861772,
      (((9999999999999999 : ℕ)/p).primeCounting - (p-1).primeCounting) =
      134415413869943 := by
  subst value
  exact semiprime_endpoint (x := 9999999999999999) (y := 861772) (r := 99999999)
    (pc := pc) (sel := sel) (limit := 11603983879) (c := 134415413869943) ranks
    (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide)
    (by decide) (by decide) (by decide) (by decide)
    primes total

/-- The finite sum counted here is the semiprime term in Meissel's formula. -/
theorem correction16 :
    ∑ p ∈ outer 9999999999999999 861772,
      (((9999999999999999 : ℕ)/p).primeCounting - (p-1).primeCounting) =
      134415413869943 :=
  finite_sum WordCert16.pc WordCert16.sel WordCert16.valAt rfl
    WordCert16.oracle WordCert16.primes_match WordCert16.semiprime_correction

end FiroozCount
#print axioms FiroozCount.correction16

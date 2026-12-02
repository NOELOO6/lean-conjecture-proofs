import LowerSieveCutoffs
import SharedLower16Rough

namespace FiroozCount.SharedLower16

/-- After the lower sieve has been verified, its remaining input is the sum over upper primes. -/
theorem full_rough_from_upper
    (upper : linearSum (fun i => primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))
       19244 49229 = 46811866351027) :
    phi 9999999999999999 (861772 : ℕ).factorial = 413653754835396 :=
  rough_of_lower_upper rough upper

end FiroozCount.SharedLower16
#print axioms FiroozCount.SharedLower16.rough
#print axioms FiroozCount.SharedLower16.full_rough_from_upper

import OriginalSieve15Rough
import Total15Result
import DagCount
namespace FiroozCount.OriginalEnd15
open WordCert15
theorem count : (999999999999999 : ℕ).primeCounting = Firoozbakht.tabulated 15 :=
  count_frozen_root (x := 999999999999999) (y := 400000) (r := 31622776) (ph := 43779701413103)
    (val := Firoozbakht.tabulated 15) (sums := 15839624880369) (pc := WordCert15.pc) (sel := WordCert15.sel)
    WordCert15.oracle (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    WordCert15.primes_match OriginalSieve15.phi_result WordCert15.total_queries (by decide +kernel)
theorem verified : Firoozbakht.below 15 = Firoozbakht.tabulated 15 :=
  count_boundary 15 999999999999999 (Firoozbakht.tabulated 15) (by decide) count
end FiroozCount.OriginalEnd15
#print axioms FiroozCount.OriginalEnd15.verified

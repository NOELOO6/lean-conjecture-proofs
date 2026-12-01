import Dag13Phi
import Total13Result
import DagCount
namespace FiroozCount.Transfer13
open WordCert13
theorem count : (9999999999999:ℕ).primeCounting=Firoozbakht.tabulated 13 :=
  count_frozen_root (x:=9999999999999) (y:=43088) (r:=3162277) (ph:=530319039065) (val:=Firoozbakht.tabulated 13)
    (sums:=210154839457) (pc:=WordCert13.pc) (sel:=WordCert13.sel) WordCert13.oracle
    (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    WordCert13.primes_match D13.phi_result WordCert13.total_queries (by decide +kernel)
theorem verified : Firoozbakht.below 13=Firoozbakht.tabulated 13 :=
  count_boundary 13 9999999999999 (Firoozbakht.tabulated 13) (by decide) count
end FiroozCount.Transfer13
#print axioms FiroozCount.Transfer13.verified

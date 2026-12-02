import Dag14Phi
import Total14Result
import DagCount
namespace FiroozCount.Transfer14
open WordCert14
theorem count : (99999999999999:ℕ).primeCounting=Firoozbakht.tabulated 14 :=
  count_frozen_root (x:=99999999999999) (y:=92832) (r:=9999999) (ph:=4951035912648) (val:=Firoozbakht.tabulated 14)
    (sums:=1966886245149) (pc:=WordCert14.pc) (sel:=WordCert14.sel) WordCert14.oracle
    (by symm; apply Nat.eq_sqrt.mpr; constructor <;> decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    WordCert14.primes_match D14.phi_result WordCert14.total_queries (by decide +kernel)
theorem verified : Firoozbakht.below 14=Firoozbakht.tabulated 14 :=
  count_boundary 14 99999999999999 (Firoozbakht.tabulated 14) (by decide) count
end FiroozCount.Transfer14
#print axioms FiroozCount.Transfer14.verified

import Lmo5Phi
import Word5Q0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem final_sum : 10163+pc 184-1-(WordCert5.qv0+triangleFast (pc 184)-triangleFast (pc 316))=Firoozbakht.tabulated 5 := by decide +kernel
theorem count : (99999:ℕ).primeCounting=Firoozbakht.tabulated 5 :=
  count_frozen_root (x:=99999) (y:=184) (r:=316) (ph:=10163) (val:=Firoozbakht.tabulated 5)
    (sums:=WordCert5.qv0) (pc:=pc) (sel:=WordCert5.sel) ranks (by decide +kernel) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) (by decide) WordCert5.primes_match phi_result WordCert5.qc0 final_sum
theorem verified : Firoozbakht.below 5=Firoozbakht.tabulated 5 :=
  count_boundary 5 99999 (Firoozbakht.tabulated 5) (by decide) count
end FiroozCount.Lmo5
#print axioms FiroozCount.Lmo5.verified

import Inner5Seed
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.InnerCert5
open Wheel30
def ps0 : List ℕ := eval% desc seedBit 7 12
theorem list0 : ps0=desc seedBit 7 12 := by decide +kernel
def rs0 : List SweepRow := eval% ps0.map (sweepRow 1024)
theorem rs_ok0 : rs0=ps0.map (sweepRow 1024) := by decide +kernel
def flagged0 : ℕ := eval% flags (ps0.map slot)
theorem flagged_ok0 : flagged0=flags (ps0.map slot) := by decide +kernel
def panel0 : PrimePanel 1024 7 19 :=
  primePanel seedBit (by decide) ps0 list0 (fun n _ h=>seed_ok n (by omega)) rs0 rs_ok0 flagged0 flagged_ok0
end FiroozCount.InnerCert5

import Inner5Seed
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.InnerCert5
open Wheel30
def ps1 : List ℕ := eval% desc seedBit 19 12
theorem list1 : ps1=desc seedBit 19 12 := by decide +kernel
def rs1 : List SweepRow := eval% ps1.map (sweepRow 1024)
theorem rs_ok1 : rs1=ps1.map (sweepRow 1024) := by decide +kernel
def flagged1 : ℕ := eval% flags (ps1.map slot)
theorem flagged_ok1 : flagged1=flags (ps1.map slot) := by decide +kernel
def panel1 : PrimePanel 1024 19 31 :=
  primePanel seedBit (by decide) ps1 list1 (fun n _ h=>seed_ok n (by omega)) rs1 rs_ok1 flagged1 flagged_ok1
end FiroozCount.InnerCert5

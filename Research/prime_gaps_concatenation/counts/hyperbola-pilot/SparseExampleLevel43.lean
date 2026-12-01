import PartialPanels
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SparseExample
open Wheel30
def ps43 : List ℕ := eval% desc fastPrime 24 20
theorem ps43_ok : ps43=desc fastPrime 24 20 := by decide +kernel
def rows43 := eval% ps43.map (sweepRow 256)
theorem rows43_ok : rows43=ps43.map (sweepRow 256) := by decide +kernel
def rest43 : ℕ := eval% flags (ps43.map slot)
theorem rest43_ok : rest43=flags (ps43.map slot) := by decide +kernel
def panel43 : PrimePanel 256 24 44 :=
  primePanel fastPrime (by decide) ps43 ps43_ok (fun n _ _=>Bool.eq_iff_iff.mpr (by simp only [fastPrime_spec,decide_eq_true_eq])) rows43 rows43_ok rest43 rest43_ok
end FiroozCount.SparseExample

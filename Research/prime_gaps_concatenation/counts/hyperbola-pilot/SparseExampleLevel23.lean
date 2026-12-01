import PartialPanels
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SparseExample
open Wheel30
def ps23 : List ℕ := eval% desc fastPrime 12 12
theorem ps23_ok : ps23=desc fastPrime 12 12 := by decide +kernel
def rows23 := eval% ps23.map (sweepRow 256)
theorem rows23_ok : rows23=ps23.map (sweepRow 256) := by decide +kernel
def rest23 : ℕ := eval% flags (ps23.map slot)
theorem rest23_ok : rest23=flags (ps23.map slot) := by decide +kernel
def panel23 : PrimePanel 256 12 24 :=
  primePanel fastPrime (by decide) ps23 ps23_ok (fun n _ _=>Bool.eq_iff_iff.mpr (by simp only [fastPrime_spec,decide_eq_true_eq])) rows23 rows23_ok rest23 rest23_ok
end FiroozCount.SparseExample

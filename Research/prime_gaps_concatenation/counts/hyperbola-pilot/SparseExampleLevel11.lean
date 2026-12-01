import PartialPanels
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SparseExample
open Wheel30
def ps11 : List ℕ := eval% desc fastPrime 7 5
theorem ps11_ok : ps11=desc fastPrime 7 5 := by decide +kernel
def rows11 := eval% ps11.map (sweepRow 256)
theorem rows11_ok : rows11=ps11.map (sweepRow 256) := by decide +kernel
def rest11 : ℕ := eval% flags (ps11.map slot)
theorem rest11_ok : rest11=flags (ps11.map slot) := by decide +kernel
def panel11 : PrimePanel 256 7 12 :=
  primePanel fastPrime (by decide) ps11 ps11_ok (fun n _ _=>Bool.eq_iff_iff.mpr (by simp only [fastPrime_spec,decide_eq_true_eq])) rows11 rows11_ok rest11 rest11_ok
end FiroozCount.SparseExample

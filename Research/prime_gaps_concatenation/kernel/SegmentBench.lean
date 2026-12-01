import SegmentCounter
import Mathlib.Tactic.Eval
open FiroozCount

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Publish this fast-evaluated integer only after the kernel checks equality
with the proved algorithm. It is an input to a check, never an assumption. -/
def benchRank (width y base : ℕ) :=
  segmentNumber (rowsOf width y) base width

def guess (width y base : ℕ) := benchRank width y base

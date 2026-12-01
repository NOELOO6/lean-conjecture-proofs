import GridBlocksVerifyRows0
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem facts (i : ℕ) (h : i<11) : level i<level (i+1) ∧ fastPrime (level (i+1))=true ∧ 5<level (i+1) ∧ emptyGap (level i) (level (i+1))=true ∧ row i=sweepRow 256 (level (i+1)) := of_decide_eq_true (ffj0_11 i (Nat.zero_le _) h)
def family : SweepFamily 256 where
  level := level
  row := row
  size := 11
  first := by decide
  grows i h := (facts i h).1
  prime i h := (fastPrime_spec _).mp (facts i h).2.1
  above i h := (facts i h).2.2.1
  gap i h := (facts i h).2.2.2.1
  exact_row i h := (facts i h).2.2.2.2
end FiroozCount.GridBlocks

import SieveLedger5Shape
import SieveLedger5TerminalDone
import SieveLedger5JumpDone
import SieveLedger5GapDone
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem admissible : GapSound gate := by
  apply prevGate_sound Loss5.ranks
  intro q h active
  have v:=allGap q (by omega);simpa only [gapsTest,active,decide_false,Bool.false_or] using v
theorem phi_result : phi 99999 (184:ℕ).factorial=10163 :=
  rough_of_lookups Loss5.pc Lmo5.atPrime admissible Loss5.ranks Lmo5.index_actual
    (fun j h=>receipt_ok Loss5.leaves (terms j) (of_decide_eq_true (allTerminal j h))) allJump (by decide +kernel)
end FiroozCount.SieveLedger5

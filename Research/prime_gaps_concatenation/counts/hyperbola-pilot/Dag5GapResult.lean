import Dag5GapPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.D5
theorem gp0_185 : ∀ i, 0 ≤ i → i < 185 → gapTest i=true := check_join gap0 gap128
theorem admissible : GapSound gate := by
  apply prevGate_sound Lmo5.small_rank_ok
  intro p hp ne
  have h:=gp0_185 p (Nat.zero_le p) (by omega)
  simpa only [gapTest,ne,decide_false,Bool.false_or] using h
end FiroozCount.D5

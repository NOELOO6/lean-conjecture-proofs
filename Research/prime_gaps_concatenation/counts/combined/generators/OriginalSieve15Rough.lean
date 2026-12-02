import OriginalSieve15TerminalDone
import OriginalSieve15JumpDone
import SieveLedger15Shape
import LedgerMath15lowCVerified
import LedgerMath15wheelVerified
import BaseLookups15RankVerified
import BaseLookups15GapVerified
import IndependentCubicLeaves15End
import OriginalGrid15Through50Verified
import OriginalGrid15Through200Verified
import OriginalGrid15Through1000Verified
import OriginalBig15Verified
import Quick15Rank
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.OriginalSieve15
theorem terminal_ok (i : ℕ) (h : i < 6075094) : (SieveLedger15.terms i).val = phi (SieveLedger15.terms i).x (SieveLedger15.terms i).p.factorial := by
  apply assembled_terminal (allTerminal i h)
  · exact fun j hj=>BaseLookups15.ranks j (by omega)
  · exact LedgerMath15.wheels
  · intro kind lo hi
    by_cases small : (SieveLedger15.terms i).x≤50380800
    · exact OriginalGrid15Through50.verified i h kind lo small
    by_cases medium : (SieveLedger15.terms i).x≤201523200
    · exact OriginalGrid15Through200.verified i h kind (by omega) medium
    exact OriginalGrid15Through1000.verified i h kind (by omega) hi
  · exact fun bottom=>IndependentCubicLeaves15.last_values i bottom h
theorem jump_ok (i : ℕ) (h : i < 7387818) : revealedJump Nat.primeCounting Lmo15.atPrime SieveLedger15.terms SieveLedger15.rows 6075094 i=true := by
  apply assembled_jump (allJump i h) Lmo15.numeric_rank_ok LedgerMath15.small_cubes
  exact OriginalBig15.verified
theorem phi_result : phi 999999999999999 (400000:ℕ).factorial=43779701413103 := by
  apply SieveLedger15.rough_of_lookups Nat.primeCounting Lmo15.atPrime BaseLookups15.gaps (fun _ _=>rfl) Lmo15.index_actual terminal_ok jump_ok
  rw [←Lmo15.numeric_rank_ok 399989 (by decide),←Lmo15.numeric_rank_ok 400000 (by decide)];decide +kernel
end FiroozCount.OriginalSieve15
#print axioms FiroozCount.OriginalSieve15.phi_result

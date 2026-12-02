import Dag14GapResult
import Dag14Join1At0
import Dag14Join1At64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.D14
theorem b0_13908645 : (i : ℕ) → (0 ≤ i) → (i < 13908645) → test i=true := check_join b0_8388608 b8388608_13908645
theorem phi_result : phi 99999999999999 (92832:ℕ).factorial=4951035912648 :=
  hint_root (index:=13908644) (cap:=13908645) (p:=92831) leaves admissible ranks
    (fun i h=>b0_13908645 i (Nat.zero_le _) h) (by decide) (by decide +kernel)
    (by decide) (by decide) (by decide +kernel)
end FiroozCount.D14
#print axioms FiroozCount.D14.phi_result

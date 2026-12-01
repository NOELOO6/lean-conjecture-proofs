import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qval72 : ℕ := eval% sumValues value (q72.take 128)
theorem qcheck72 : sumValues value (q72.take 128)=qval72 := by decide +kernel
end FiroozCount.Flat10

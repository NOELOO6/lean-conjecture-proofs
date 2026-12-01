import Flat9Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat9
def qval24 : ℕ := eval% sumValues value (q24.take 128)
theorem qcheck24 : sumValues value (q24.take 128)=qval24 := by decide +kernel
def qval25 : ℕ := eval% sumValues value (q25.take 128)
theorem qcheck25 : sumValues value (q25.take 128)=qval25 := by decide +kernel
end FiroozCount.Flat9

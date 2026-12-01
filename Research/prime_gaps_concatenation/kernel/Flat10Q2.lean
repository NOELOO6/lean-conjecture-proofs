import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qval16 : ℕ := eval% sumValues value (q16.take 128)
theorem qcheck16 : sumValues value (q16.take 128)=qval16 := by decide +kernel
def qval17 : ℕ := eval% sumValues value (q17.take 128)
theorem qcheck17 : sumValues value (q17.take 128)=qval17 := by decide +kernel
def qval18 : ℕ := eval% sumValues value (q18.take 128)
theorem qcheck18 : sumValues value (q18.take 128)=qval18 := by decide +kernel
def qval19 : ℕ := eval% sumValues value (q19.take 128)
theorem qcheck19 : sumValues value (q19.take 128)=qval19 := by decide +kernel
def qval20 : ℕ := eval% sumValues value (q20.take 128)
theorem qcheck20 : sumValues value (q20.take 128)=qval20 := by decide +kernel
def qval21 : ℕ := eval% sumValues value (q21.take 128)
theorem qcheck21 : sumValues value (q21.take 128)=qval21 := by decide +kernel
def qval22 : ℕ := eval% sumValues value (q22.take 128)
theorem qcheck22 : sumValues value (q22.take 128)=qval22 := by decide +kernel
def qval23 : ℕ := eval% sumValues value (q23.take 128)
theorem qcheck23 : sumValues value (q23.take 128)=qval23 := by decide +kernel
end FiroozCount.Flat10

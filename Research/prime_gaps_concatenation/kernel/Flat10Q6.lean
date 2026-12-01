import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qval48 : ℕ := eval% sumValues value (q48.take 128)
theorem qcheck48 : sumValues value (q48.take 128)=qval48 := by decide +kernel
def qval49 : ℕ := eval% sumValues value (q49.take 128)
theorem qcheck49 : sumValues value (q49.take 128)=qval49 := by decide +kernel
def qval50 : ℕ := eval% sumValues value (q50.take 128)
theorem qcheck50 : sumValues value (q50.take 128)=qval50 := by decide +kernel
def qval51 : ℕ := eval% sumValues value (q51.take 128)
theorem qcheck51 : sumValues value (q51.take 128)=qval51 := by decide +kernel
def qval52 : ℕ := eval% sumValues value (q52.take 128)
theorem qcheck52 : sumValues value (q52.take 128)=qval52 := by decide +kernel
def qval53 : ℕ := eval% sumValues value (q53.take 128)
theorem qcheck53 : sumValues value (q53.take 128)=qval53 := by decide +kernel
def qval54 : ℕ := eval% sumValues value (q54.take 128)
theorem qcheck54 : sumValues value (q54.take 128)=qval54 := by decide +kernel
def qval55 : ℕ := eval% sumValues value (q55.take 128)
theorem qcheck55 : sumValues value (q55.take 128)=qval55 := by decide +kernel
end FiroozCount.Flat10

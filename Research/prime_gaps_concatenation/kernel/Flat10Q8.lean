import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qval64 : ℕ := eval% sumValues value (q64.take 128)
theorem qcheck64 : sumValues value (q64.take 128)=qval64 := by decide +kernel
def qval65 : ℕ := eval% sumValues value (q65.take 128)
theorem qcheck65 : sumValues value (q65.take 128)=qval65 := by decide +kernel
def qval66 : ℕ := eval% sumValues value (q66.take 128)
theorem qcheck66 : sumValues value (q66.take 128)=qval66 := by decide +kernel
def qval67 : ℕ := eval% sumValues value (q67.take 128)
theorem qcheck67 : sumValues value (q67.take 128)=qval67 := by decide +kernel
def qval68 : ℕ := eval% sumValues value (q68.take 128)
theorem qcheck68 : sumValues value (q68.take 128)=qval68 := by decide +kernel
def qval69 : ℕ := eval% sumValues value (q69.take 128)
theorem qcheck69 : sumValues value (q69.take 128)=qval69 := by decide +kernel
def qval70 : ℕ := eval% sumValues value (q70.take 128)
theorem qcheck70 : sumValues value (q70.take 128)=qval70 := by decide +kernel
def qval71 : ℕ := eval% sumValues value (q71.take 128)
theorem qcheck71 : sumValues value (q71.take 128)=qval71 := by decide +kernel
end FiroozCount.Flat10

import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qval32 : ℕ := eval% sumValues value (q32.take 128)
theorem qcheck32 : sumValues value (q32.take 128)=qval32 := by decide +kernel
def qval33 : ℕ := eval% sumValues value (q33.take 128)
theorem qcheck33 : sumValues value (q33.take 128)=qval33 := by decide +kernel
def qval34 : ℕ := eval% sumValues value (q34.take 128)
theorem qcheck34 : sumValues value (q34.take 128)=qval34 := by decide +kernel
def qval35 : ℕ := eval% sumValues value (q35.take 128)
theorem qcheck35 : sumValues value (q35.take 128)=qval35 := by decide +kernel
def qval36 : ℕ := eval% sumValues value (q36.take 128)
theorem qcheck36 : sumValues value (q36.take 128)=qval36 := by decide +kernel
def qval37 : ℕ := eval% sumValues value (q37.take 128)
theorem qcheck37 : sumValues value (q37.take 128)=qval37 := by decide +kernel
def qval38 : ℕ := eval% sumValues value (q38.take 128)
theorem qcheck38 : sumValues value (q38.take 128)=qval38 := by decide +kernel
def qval39 : ℕ := eval% sumValues value (q39.take 128)
theorem qcheck39 : sumValues value (q39.take 128)=qval39 := by decide +kernel
end FiroozCount.Flat10

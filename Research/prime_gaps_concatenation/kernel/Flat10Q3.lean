import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qval24 : ℕ := eval% sumValues value (q24.take 128)
theorem qcheck24 : sumValues value (q24.take 128)=qval24 := by decide +kernel
def qval25 : ℕ := eval% sumValues value (q25.take 128)
theorem qcheck25 : sumValues value (q25.take 128)=qval25 := by decide +kernel
def qval26 : ℕ := eval% sumValues value (q26.take 128)
theorem qcheck26 : sumValues value (q26.take 128)=qval26 := by decide +kernel
def qval27 : ℕ := eval% sumValues value (q27.take 128)
theorem qcheck27 : sumValues value (q27.take 128)=qval27 := by decide +kernel
def qval28 : ℕ := eval% sumValues value (q28.take 128)
theorem qcheck28 : sumValues value (q28.take 128)=qval28 := by decide +kernel
def qval29 : ℕ := eval% sumValues value (q29.take 128)
theorem qcheck29 : sumValues value (q29.take 128)=qval29 := by decide +kernel
def qval30 : ℕ := eval% sumValues value (q30.take 128)
theorem qcheck30 : sumValues value (q30.take 128)=qval30 := by decide +kernel
def qval31 : ℕ := eval% sumValues value (q31.take 128)
theorem qcheck31 : sumValues value (q31.take 128)=qval31 := by decide +kernel
end FiroozCount.Flat10

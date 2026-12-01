import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qval8 : ℕ := eval% sumValues value (q8.take 128)
theorem qcheck8 : sumValues value (q8.take 128)=qval8 := by decide +kernel
def qval9 : ℕ := eval% sumValues value (q9.take 128)
theorem qcheck9 : sumValues value (q9.take 128)=qval9 := by decide +kernel
def qval10 : ℕ := eval% sumValues value (q10.take 128)
theorem qcheck10 : sumValues value (q10.take 128)=qval10 := by decide +kernel
def qval11 : ℕ := eval% sumValues value (q11.take 128)
theorem qcheck11 : sumValues value (q11.take 128)=qval11 := by decide +kernel
def qval12 : ℕ := eval% sumValues value (q12.take 128)
theorem qcheck12 : sumValues value (q12.take 128)=qval12 := by decide +kernel
def qval13 : ℕ := eval% sumValues value (q13.take 128)
theorem qcheck13 : sumValues value (q13.take 128)=qval13 := by decide +kernel
def qval14 : ℕ := eval% sumValues value (q14.take 128)
theorem qcheck14 : sumValues value (q14.take 128)=qval14 := by decide +kernel
def qval15 : ℕ := eval% sumValues value (q15.take 128)
theorem qcheck15 : sumValues value (q15.take 128)=qval15 := by decide +kernel
end FiroozCount.Flat10

import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qval0 : ℕ := eval% sumValues value (q0.take 128)
theorem qcheck0 : sumValues value (q0.take 128)=qval0 := by decide +kernel
def qval1 : ℕ := eval% sumValues value (q1.take 128)
theorem qcheck1 : sumValues value (q1.take 128)=qval1 := by decide +kernel
def qval2 : ℕ := eval% sumValues value (q2.take 128)
theorem qcheck2 : sumValues value (q2.take 128)=qval2 := by decide +kernel
def qval3 : ℕ := eval% sumValues value (q3.take 128)
theorem qcheck3 : sumValues value (q3.take 128)=qval3 := by decide +kernel
def qval4 : ℕ := eval% sumValues value (q4.take 128)
theorem qcheck4 : sumValues value (q4.take 128)=qval4 := by decide +kernel
def qval5 : ℕ := eval% sumValues value (q5.take 128)
theorem qcheck5 : sumValues value (q5.take 128)=qval5 := by decide +kernel
def qval6 : ℕ := eval% sumValues value (q6.take 128)
theorem qcheck6 : sumValues value (q6.take 128)=qval6 := by decide +kernel
def qval7 : ℕ := eval% sumValues value (q7.take 128)
theorem qcheck7 : sumValues value (q7.take 128)=qval7 := by decide +kernel
end FiroozCount.Flat10

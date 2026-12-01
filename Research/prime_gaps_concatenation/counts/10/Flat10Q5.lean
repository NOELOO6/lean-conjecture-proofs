import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def qval40 : ℕ := eval% sumValues value (q40.take 128)
theorem qcheck40 : sumValues value (q40.take 128)=qval40 := by decide +kernel
def qval41 : ℕ := eval% sumValues value (q41.take 128)
theorem qcheck41 : sumValues value (q41.take 128)=qval41 := by decide +kernel
def qval42 : ℕ := eval% sumValues value (q42.take 128)
theorem qcheck42 : sumValues value (q42.take 128)=qval42 := by decide +kernel
def qval43 : ℕ := eval% sumValues value (q43.take 128)
theorem qcheck43 : sumValues value (q43.take 128)=qval43 := by decide +kernel
def qval44 : ℕ := eval% sumValues value (q44.take 128)
theorem qcheck44 : sumValues value (q44.take 128)=qval44 := by decide +kernel
def qval45 : ℕ := eval% sumValues value (q45.take 128)
theorem qcheck45 : sumValues value (q45.take 128)=qval45 := by decide +kernel
def qval46 : ℕ := eval% sumValues value (q46.take 128)
theorem qcheck46 : sumValues value (q46.take 128)=qval46 := by decide +kernel
def qval47 : ℕ := eval% sumValues value (q47.take 128)
theorem qcheck47 : sumValues value (q47.take 128)=qval47 := by decide +kernel
end FiroozCount.Flat10

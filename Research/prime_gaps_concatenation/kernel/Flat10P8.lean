import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def pval64 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p64 k64
theorem pcheck64 : cachedSlice Small.cache pc 4640371 9999999999 4 p64 k64=pval64 := by decide +kernel
def pval65 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p65 k65
theorem pcheck65 : cachedSlice Small.cache pc 4640371 9999999999 4 p65 k65=pval65 := by decide +kernel
def pval66 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p66 k66
theorem pcheck66 : cachedSlice Small.cache pc 4640371 9999999999 4 p66 k66=pval66 := by decide +kernel
def pval67 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p67 k67
theorem pcheck67 : cachedSlice Small.cache pc 4640371 9999999999 4 p67 k67=pval67 := by decide +kernel
def pval68 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p68 k68
theorem pcheck68 : cachedSlice Small.cache pc 4640371 9999999999 4 p68 k68=pval68 := by decide +kernel
def pval69 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p69 k69
theorem pcheck69 : cachedSlice Small.cache pc 4640371 9999999999 4 p69 k69=pval69 := by decide +kernel
def pval70 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p70 k70
theorem pcheck70 : cachedSlice Small.cache pc 4640371 9999999999 4 p70 k70=pval70 := by decide +kernel
def pval71 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p71 k71
theorem pcheck71 : cachedSlice Small.cache pc 4640371 9999999999 4 p71 k71=pval71 := by decide +kernel
end FiroozCount.Flat10

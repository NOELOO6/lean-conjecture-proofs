import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def pval0 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p0 k0
theorem pcheck0 : cachedSlice Small.cache pc 4640371 9999999999 4 p0 k0=pval0 := by decide +kernel
def pval1 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p1 k1
theorem pcheck1 : cachedSlice Small.cache pc 4640371 9999999999 4 p1 k1=pval1 := by decide +kernel
def pval2 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p2 k2
theorem pcheck2 : cachedSlice Small.cache pc 4640371 9999999999 4 p2 k2=pval2 := by decide +kernel
def pval3 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p3 k3
theorem pcheck3 : cachedSlice Small.cache pc 4640371 9999999999 4 p3 k3=pval3 := by decide +kernel
def pval4 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p4 k4
theorem pcheck4 : cachedSlice Small.cache pc 4640371 9999999999 4 p4 k4=pval4 := by decide +kernel
def pval5 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p5 k5
theorem pcheck5 : cachedSlice Small.cache pc 4640371 9999999999 4 p5 k5=pval5 := by decide +kernel
def pval6 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p6 k6
theorem pcheck6 : cachedSlice Small.cache pc 4640371 9999999999 4 p6 k6=pval6 := by decide +kernel
def pval7 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p7 k7
theorem pcheck7 : cachedSlice Small.cache pc 4640371 9999999999 4 p7 k7=pval7 := by decide +kernel
end FiroozCount.Flat10

import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def pval8 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p8 k8
theorem pcheck8 : cachedSlice Small.cache pc 4640371 9999999999 4 p8 k8=pval8 := by decide +kernel
def pval9 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p9 k9
theorem pcheck9 : cachedSlice Small.cache pc 4640371 9999999999 4 p9 k9=pval9 := by decide +kernel
def pval10 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p10 k10
theorem pcheck10 : cachedSlice Small.cache pc 4640371 9999999999 4 p10 k10=pval10 := by decide +kernel
def pval11 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p11 k11
theorem pcheck11 : cachedSlice Small.cache pc 4640371 9999999999 4 p11 k11=pval11 := by decide +kernel
def pval12 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p12 k12
theorem pcheck12 : cachedSlice Small.cache pc 4640371 9999999999 4 p12 k12=pval12 := by decide +kernel
def pval13 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p13 k13
theorem pcheck13 : cachedSlice Small.cache pc 4640371 9999999999 4 p13 k13=pval13 := by decide +kernel
def pval14 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p14 k14
theorem pcheck14 : cachedSlice Small.cache pc 4640371 9999999999 4 p14 k14=pval14 := by decide +kernel
def pval15 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p15 k15
theorem pcheck15 : cachedSlice Small.cache pc 4640371 9999999999 4 p15 k15=pval15 := by decide +kernel
end FiroozCount.Flat10

import Flat9Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat9
def pval16 : ℕ := eval% cachedSlice Small.cache pc 999000 999999999 8 p16 k16
theorem pcheck16 : cachedSlice Small.cache pc 999000 999999999 8 p16 k16=pval16 := by decide +kernel
def pval17 : ℕ := eval% cachedSlice Small.cache pc 999000 999999999 8 p17 k17
theorem pcheck17 : cachedSlice Small.cache pc 999000 999999999 8 p17 k17=pval17 := by decide +kernel
def pval18 : ℕ := eval% cachedSlice Small.cache pc 999000 999999999 8 p18 k18
theorem pcheck18 : cachedSlice Small.cache pc 999000 999999999 8 p18 k18=pval18 := by decide +kernel
def pval19 : ℕ := eval% cachedSlice Small.cache pc 999000 999999999 8 p19 k19
theorem pcheck19 : cachedSlice Small.cache pc 999000 999999999 8 p19 k19=pval19 := by decide +kernel
def pval20 : ℕ := eval% cachedSlice Small.cache pc 999000 999999999 8 p20 k20
theorem pcheck20 : cachedSlice Small.cache pc 999000 999999999 8 p20 k20=pval20 := by decide +kernel
end FiroozCount.Flat9

import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def pval32 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p32 k32
theorem pcheck32 : cachedSlice Small.cache pc 4640371 9999999999 4 p32 k32=pval32 := by decide +kernel
def pval33 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p33 k33
theorem pcheck33 : cachedSlice Small.cache pc 4640371 9999999999 4 p33 k33=pval33 := by decide +kernel
def pval34 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p34 k34
theorem pcheck34 : cachedSlice Small.cache pc 4640371 9999999999 4 p34 k34=pval34 := by decide +kernel
def pval35 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p35 k35
theorem pcheck35 : cachedSlice Small.cache pc 4640371 9999999999 4 p35 k35=pval35 := by decide +kernel
def pval36 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p36 k36
theorem pcheck36 : cachedSlice Small.cache pc 4640371 9999999999 4 p36 k36=pval36 := by decide +kernel
def pval37 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p37 k37
theorem pcheck37 : cachedSlice Small.cache pc 4640371 9999999999 4 p37 k37=pval37 := by decide +kernel
def pval38 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p38 k38
theorem pcheck38 : cachedSlice Small.cache pc 4640371 9999999999 4 p38 k38=pval38 := by decide +kernel
def pval39 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p39 k39
theorem pcheck39 : cachedSlice Small.cache pc 4640371 9999999999 4 p39 k39=pval39 := by decide +kernel
end FiroozCount.Flat10

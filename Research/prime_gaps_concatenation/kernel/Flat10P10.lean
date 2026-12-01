import Flat10Shared
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def pval80 : ℕ := eval% cachedSlice Small.cache pc 4640371 9999999999 4 p80 k80
theorem pcheck80 : cachedSlice Small.cache pc 4640371 9999999999 4 p80 k80=pval80 := by decide +kernel
end FiroozCount.Flat10

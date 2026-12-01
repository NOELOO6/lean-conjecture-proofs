import Lmo5DensityTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem dense0 : DenseSegment smallRank 0 185 0 42 :=
  dense_segment (bit:=primeBit) 0 185 0 42 (fun q _ h=>primeBit_ok q (by omega)) (by decide +kernel)
end FiroozCount.Lmo5

import Lmo5IndexBase
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem ix0 : IndexSegment atPrime 0 185 0 42 :=
  walk_segment (flag:=primeBit) 0 185 0 42 (fun q _ h=>primeBit_ok q (by omega)) (by decide +kernel)
end FiroozCount.Lmo5

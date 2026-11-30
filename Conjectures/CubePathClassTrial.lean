import Conjectures.CubePathCharts
namespace Conjectures.CubePath
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem firstChecks :
    (((List.finRange 8).permutations.take 70).all (orderCheck charts chartCodes))=true := by decide +kernel
end Conjectures.CubePath

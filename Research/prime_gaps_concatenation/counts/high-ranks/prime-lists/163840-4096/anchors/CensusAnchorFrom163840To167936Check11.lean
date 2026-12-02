import CensusAnchorFrom163840To167936Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom163840To167936
theorem c2816 : batchCheck test 2816 32=true := by decide +kernel
theorem b2816 : (i : ℕ) → (2816 ≤ i) → (i < 2848) → test i=true := batchCheck_ok _ _ _ c2816
theorem c2848 : batchCheck test 2848 32=true := by decide +kernel
theorem b2848 : (i : ℕ) → (2848 ≤ i) → (i < 2880) → test i=true := batchCheck_ok _ _ _ c2848
theorem c2880 : batchCheck test 2880 32=true := by decide +kernel
theorem b2880 : (i : ℕ) → (2880 ≤ i) → (i < 2912) → test i=true := batchCheck_ok _ _ _ c2880
theorem c2912 : batchCheck test 2912 32=true := by decide +kernel
theorem b2912 : (i : ℕ) → (2912 ≤ i) → (i < 2944) → test i=true := batchCheck_ok _ _ _ c2912
theorem c2944 : batchCheck test 2944 7=true := by decide +kernel
theorem b2944 : (i : ℕ) → (2944 ≤ i) → (i < 2951) → test i=true := batchCheck_ok _ _ _ c2944
end FiroozCount.CensusAnchorFrom163840To167936

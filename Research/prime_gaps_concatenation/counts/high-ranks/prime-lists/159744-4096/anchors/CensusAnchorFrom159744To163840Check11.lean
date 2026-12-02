import CensusAnchorFrom159744To163840Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom159744To163840
theorem c2816 : batchCheck test 2816 32=true := by decide +kernel
theorem b2816 : (i : ℕ) → (2816 ≤ i) → (i < 2848) → test i=true := batchCheck_ok _ _ _ c2816
theorem c2848 : batchCheck test 2848 32=true := by decide +kernel
theorem b2848 : (i : ℕ) → (2848 ≤ i) → (i < 2880) → test i=true := batchCheck_ok _ _ _ c2848
theorem c2880 : batchCheck test 2880 3=true := by decide +kernel
theorem b2880 : (i : ℕ) → (2880 ≤ i) → (i < 2883) → test i=true := batchCheck_ok _ _ _ c2880
end FiroozCount.CensusAnchorFrom159744To163840

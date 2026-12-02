import CensusAnchorFrom258048To262144Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom258048To262144
theorem c3840 : batchCheck test 3840 32=true := by decide +kernel
theorem b3840 : (i : ℕ) → (3840 ≤ i) → (i < 3872) → test i=true := batchCheck_ok _ _ _ c3840
theorem c3872 : batchCheck test 3872 32=true := by decide +kernel
theorem b3872 : (i : ℕ) → (3872 ≤ i) → (i < 3904) → test i=true := batchCheck_ok _ _ _ c3872
theorem c3904 : batchCheck test 3904 32=true := by decide +kernel
theorem b3904 : (i : ℕ) → (3904 ≤ i) → (i < 3936) → test i=true := batchCheck_ok _ _ _ c3904
theorem c3936 : batchCheck test 3936 32=true := by decide +kernel
theorem b3936 : (i : ℕ) → (3936 ≤ i) → (i < 3968) → test i=true := batchCheck_ok _ _ _ c3936
theorem c3968 : batchCheck test 3968 32=true := by decide +kernel
theorem b3968 : (i : ℕ) → (3968 ≤ i) → (i < 4000) → test i=true := batchCheck_ok _ _ _ c3968
theorem c4000 : batchCheck test 4000 32=true := by decide +kernel
theorem b4000 : (i : ℕ) → (4000 ≤ i) → (i < 4032) → test i=true := batchCheck_ok _ _ _ c4000
theorem c4032 : batchCheck test 4032 32=true := by decide +kernel
theorem b4032 : (i : ℕ) → (4032 ≤ i) → (i < 4064) → test i=true := batchCheck_ok _ _ _ c4032
theorem c4064 : batchCheck test 4064 32=true := by decide +kernel
theorem b4064 : (i : ℕ) → (4064 ≤ i) → (i < 4096) → test i=true := batchCheck_ok _ _ _ c4064
end FiroozCount.CensusAnchorFrom258048To262144

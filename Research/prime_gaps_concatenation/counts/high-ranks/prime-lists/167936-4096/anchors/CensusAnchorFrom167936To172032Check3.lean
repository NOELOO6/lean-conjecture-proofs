import CensusAnchorFrom167936To172032Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom167936To172032
theorem c768 : batchCheck test 768 32=true := by decide +kernel
theorem b768 : (i : ℕ) → (768 ≤ i) → (i < 800) → test i=true := batchCheck_ok _ _ _ c768
theorem c800 : batchCheck test 800 32=true := by decide +kernel
theorem b800 : (i : ℕ) → (800 ≤ i) → (i < 832) → test i=true := batchCheck_ok _ _ _ c800
theorem c832 : batchCheck test 832 32=true := by decide +kernel
theorem b832 : (i : ℕ) → (832 ≤ i) → (i < 864) → test i=true := batchCheck_ok _ _ _ c832
theorem c864 : batchCheck test 864 32=true := by decide +kernel
theorem b864 : (i : ℕ) → (864 ≤ i) → (i < 896) → test i=true := batchCheck_ok _ _ _ c864
theorem c896 : batchCheck test 896 32=true := by decide +kernel
theorem b896 : (i : ℕ) → (896 ≤ i) → (i < 928) → test i=true := batchCheck_ok _ _ _ c896
theorem c928 : batchCheck test 928 32=true := by decide +kernel
theorem b928 : (i : ℕ) → (928 ≤ i) → (i < 960) → test i=true := batchCheck_ok _ _ _ c928
theorem c960 : batchCheck test 960 32=true := by decide +kernel
theorem b960 : (i : ℕ) → (960 ≤ i) → (i < 992) → test i=true := batchCheck_ok _ _ _ c960
theorem c992 : batchCheck test 992 32=true := by decide +kernel
theorem b992 : (i : ℕ) → (992 ≤ i) → (i < 1024) → test i=true := batchCheck_ok _ _ _ c992
end FiroozCount.CensusAnchorFrom167936To172032
